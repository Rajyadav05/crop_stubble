-- ============================================================
-- Biomass Marketplace — Supabase Schema (Custom Auth)
-- ============================================================

-- Clean start for MVP/Hackathon
drop table if exists pricing_estimations;
drop table if exists fields cascade;
drop table if exists farmers cascade;

-- 1. FARMERS TABLE
create table farmers (
  id                 uuid primary key default gen_random_uuid(),
  full_name          text not null,
  username           text not null unique,
  email              text not null,
  password_hash      text not null,
  phone_number       text,
  state              text,
  district           text,
  village_address    text,
  preferred_crops    text[],
  total_land_area    double precision,
  profile_image_url  text,
  role               text not null default 'farmer', -- 'farmer' or 'admin'
  created_at         timestamptz default now(),
  updated_at         timestamptz default now()
);

alter table farmers disable row level security;

-- 2. FIELDS TABLE
create table fields (
  id              uuid primary key default gen_random_uuid(),
  farmer_id       uuid references farmers(id) on delete cascade,
  field_name      text not null,
  crop_type       text,
  area_sq_meters  double precision not null,
  area_acres      double precision not null,
  area_hectares   double precision not null,
  coordinates     jsonb not null,
  created_at      timestamptz default now()
);

alter table fields disable row level security;
create index if not exists idx_fields_farmer_id on fields(farmer_id);

-- 3. PRICING ESTIMATIONS TABLE
create table pricing_estimations (
  id                   uuid primary key default gen_random_uuid(),
  field_id             uuid references fields(id) on delete cascade,
  farmer_id            uuid references farmers(id) on delete cascade,
  crop_type            text not null,
  estimated_tonnes     double precision not null,
  biomass_rate         double precision not null,
  handling_cost        double precision not null,
  transport_cost       double precision not null,
  platform_fee         double precision not null,
  farmer_earnings      double precision not null,
  industry_total_cost  double precision not null,
  distance_km          double precision not null,
  created_at           timestamptz default now()
);

alter table pricing_estimations disable row level security;
create index if not exists idx_pricing_field_id on pricing_estimations(field_id);
create index if not exists idx_pricing_farmer_id on pricing_estimations(farmer_id);

-- 4. LISTINGS TABLE
drop table if exists listing_images cascade;
drop table if exists listings cascade;

create table listings (
  id                      uuid primary key default gen_random_uuid(),
  farmer_id               uuid references farmers(id) on delete cascade,
  field_id                uuid references fields(id) on delete cascade,
  crop_type               text not null,
  residue_quantity        double precision not null,
  expected_price          double precision not null,
  estimated_market_price  double precision not null,
  pickup_date             date,
  notes                   text,
  status                  text not null default 'pending', -- pending, approved, rejected, sold, paused, deleted
  deleted_at              timestamptz,
  paused_at               timestamptz,
  relisted_from_id        uuid references listings(id) on delete set null,
  created_at              timestamptz default now(),
  updated_at              timestamptz default now()
);

alter table listings enable row level security;
create index if not exists idx_listings_farmer_id on listings(farmer_id);
create index if not exists idx_listings_field_id on listings(field_id);
create index if not exists idx_listings_status on listings(status);
create index if not exists idx_listings_updated_at on listings(updated_at);

-- Trigger for updated_at
create or replace function set_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

drop trigger if exists set_listings_updated_at on listings;
create trigger set_listings_updated_at
before update on listings
for each row execute function set_updated_at();

-- Farmers can manage own listings, Admins can view all
drop policy if exists "Farmers can manage own listings" on listings;
create policy "Farmers can manage own listings"
  on listings for all
  using (
    farmer_id::text = current_setting('request.jwt.claims', true)::json->>'sub'
    or 
    (select role from farmers where id::text = current_setting('request.jwt.claims', true)::json->>'sub') = 'admin'
  );

-- 5. LISTING IMAGES TABLE
create table listing_images (
  id          uuid primary key default gen_random_uuid(),
  listing_id  uuid references listings(id) on delete cascade,
  image_url   text not null,
  created_at  timestamptz default now()
);

alter table listing_images enable row level security;

-- Image access rules: mirror the listings access + admins
drop policy if exists "Farmers can manage own listing images" on listing_images;
create policy "Farmers can manage own listing images"
  on listing_images for all
  using (
    exists (
      select 1 from listings l 
      where l.id = listing_images.listing_id 
      and (
        l.farmer_id::text = current_setting('request.jwt.claims', true)::json->>'sub'
        or 
        (select role from farmers where id::text = current_setting('request.jwt.claims', true)::json->>'sub') = 'admin'
      )
    )
  );

-- 6. STORAGE BUCKET
insert into storage.buckets (id, name, public) 
values ('listing-images', 'listing-images', false)
on conflict (id) do nothing;

-- Storage RLS
drop policy if exists "Authenticated users can upload images" on storage.objects;
create policy "Authenticated users can upload images"
  on storage.objects for insert
  with check ( bucket_id = 'listing-images' and auth.role() = 'authenticated' );

drop policy if exists "Users can view own images" on storage.objects;
create policy "Users can view own images"
  on storage.objects for select
  using ( bucket_id = 'listing-images' and auth.role() = 'authenticated' );

-- 7. ADMIN ACTIONS TABLE
create table admin_actions (
  id              uuid primary key default gen_random_uuid(),
  admin_id        uuid references farmers(id) on delete restrict,
  listing_id      uuid references listings(id) on delete cascade,
  action_type     text not null, -- 'approved', 'rejected', 'flagged'
  reason          text,
  notes           text,
  created_at      timestamptz default now()
);

alter table admin_actions enable row level security;
create index if not exists idx_admin_actions_listing_id on admin_actions(listing_id);
create index if not exists idx_admin_actions_admin_id on admin_actions(admin_id);
create index if not exists idx_admin_actions_action_type on admin_actions(action_type);

-- Admins can manage admin_actions, farmers can read actions for their listings
drop policy if exists "Admin actions RLS" on admin_actions;
create policy "Admin actions RLS"
  on admin_actions for all
  using (
    (select role from farmers where id::text = current_setting('request.jwt.claims', true)::json->>'sub') = 'admin'
    or
    exists (
      select 1 from listings l 
      where l.id = admin_actions.listing_id 
      and l.farmer_id::text = current_setting('request.jwt.claims', true)::json->>'sub'
    )
  );

-- 8. AUTO-FLAGGING TRIGGER (BACKEND LOGIC)
-- This function runs before a listing is inserted or updated
create or replace function check_suspicious_listing()
returns trigger as $$
declare
  duplicate_count int;
begin
  -- 1. Check duplicate fields (same field_id listed multiple times as pending/approved)
  select count(*) into duplicate_count
  from listings
  where field_id = new.field_id 
  and status in ('pending', 'approved') 
  and id != new.id;
  
  if duplicate_count > 0 then
    new.status := 'flagged';
    -- We can optionally insert an auto-flag admin action here if needed
  end if;

  -- 2. Check unrealistic pricing (e.g., expected price > 2x estimated market price)
  if new.expected_price > (new.estimated_market_price * 2) or new.expected_price < (new.estimated_market_price * 0.2) then
    new.status := 'flagged';
  end if;

  -- 3. Check unrealistic residue quantity (e.g., > 100 tonnes per acre might be weird, but let's just do an absolute cap for MVP)
  if new.residue_quantity > 500 then
    new.status := 'flagged';
  end if;

  -- Note: Checking missing images requires checking listing_images table, 
  -- but since listings are inserted BEFORE images, we shouldn't flag on insert based on image count.
  -- Alternatively, image checking can be done asynchronously or by the admin dashboard.

  return new;
end;
$$ language plpgsql;

drop trigger if exists auto_flag_listing_trigger on listings;
create trigger auto_flag_listing_trigger
before insert on listings
for each row execute function check_suspicious_listing();

-- ============================================================
-- 9. ORDERS TABLE (Phase 8)
-- ============================================================
create table orders (
  id uuid primary key default gen_random_uuid(),
  listing_id uuid references listings(id) on delete cascade,
  farmer_id uuid references farmers(id) on delete cascade,
  buyer_id uuid references farmers(id) on delete cascade,
  offered_price double precision not null,
  quantity double precision not null,
  status text not null default 'requested', -- requested, accepted, rejected, pickup_pending, completed
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

alter table orders enable row level security;
create index if not exists idx_orders_farmer_id on orders(farmer_id);
create index if not exists idx_orders_buyer_id on orders(buyer_id);
create index if not exists idx_orders_listing_id on orders(listing_id);

drop trigger if exists set_orders_updated_at on orders;
create trigger set_orders_updated_at
before update on orders
for each row execute function set_updated_at();

-- RLS: Farmers and Buyers can view/manage their orders, Admins can do all
drop policy if exists "Users can view and manage their orders" on orders;
create policy "Users can view and manage their orders"
  on orders for all
  using (
    farmer_id::text = current_setting('request.jwt.claims', true)::json->>'sub'
    or
    buyer_id::text = current_setting('request.jwt.claims', true)::json->>'sub'
    or 
    (select role from farmers where id::text = current_setting('request.jwt.claims', true)::json->>'sub') = 'admin'
  );

-- Function to securely accept an order and lock the listing
create or replace function accept_order(order_id_param uuid)
returns void
language plpgsql
security definer
as $$
declare
  v_listing_id uuid;
  v_farmer_id uuid;
begin
  -- 1. Get listing_id and farmer_id for this order
  select listing_id, farmer_id into v_listing_id, v_farmer_id
  from orders where id = order_id_param and status = 'requested';

  if not found then
    raise exception 'Order not found or not in requested state';
  end if;

  -- 2. Verify caller is the farmer or admin
  if v_farmer_id::text != current_setting('request.jwt.claims', true)::json->>'sub' then
    if (select role from farmers where id::text = current_setting('request.jwt.claims', true)::json->>'sub') != 'admin' then
      raise exception 'Unauthorized to accept this order';
    end if;
  end if;

  -- 3. Mark order as accepted
  update orders set status = 'accepted', updated_at = now() where id = order_id_param;

  -- 4. Mark listing as sold
  update listings set status = 'sold', updated_at = now() where id = v_listing_id;

  -- 5. Mark all other pending requests for this listing as rejected
  update orders set status = 'rejected', updated_at = now() 
  where listing_id = v_listing_id and id != order_id_param and status = 'requested';
end;
$$;

-- ============================================================
-- 10. LOGISTICS TABLE (Phase 9)
-- ============================================================
create table if not exists logistics (
  id uuid primary key default gen_random_uuid(),
  order_id uuid references orders(id) on delete restrict unique, -- unique to prevent duplicate logistics for same order
  driver_name text not null,
  driver_phone text not null,
  vehicle_number text not null,
  vehicle_type text not null,
  pickup_date date not null,
  pickup_time time not null,
  status text not null default 'assigned', -- assigned, pickup_pending, in_transit, delivered, completed, cancelled
  notes text,
  assigned_by uuid references farmers(id) on delete set null,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

alter table logistics enable row level security;
create index if not exists idx_logistics_order_id on logistics(order_id);
create index if not exists idx_logistics_status on logistics(status);
create index if not exists idx_logistics_pickup_date on logistics(pickup_date);

drop trigger if exists set_logistics_updated_at on logistics;
create trigger set_logistics_updated_at
before update on logistics
for each row execute function set_updated_at();

-- RLS: Farmers and Buyers can view logistics for their orders, Admins can do all
drop policy if exists "Users can view logistics for their orders" on logistics;
create policy "Users can view logistics for their orders"
  on logistics for select
  using (
    order_id in (
      select id from orders 
      where farmer_id::text = current_setting('request.jwt.claims', true)::json->>'sub'
         or buyer_id::text = current_setting('request.jwt.claims', true)::json->>'sub'
    )
    or (select role from farmers where id::text = current_setting('request.jwt.claims', true)::json->>'sub') = 'admin'
  );

drop policy if exists "Users can insert/update logistics for their orders" on logistics;
create policy "Users can insert/update logistics for their orders"
  on logistics for all
  using (
    order_id in (
      select id from orders 
      where farmer_id::text = current_setting('request.jwt.claims', true)::json->>'sub'
         or buyer_id::text = current_setting('request.jwt.claims', true)::json->>'sub'
    )
    or (select role from farmers where id::text = current_setting('request.jwt.claims', true)::json->>'sub') = 'admin'
  );

-- Function to securely sync logistics status back to the order
create or replace function sync_logistics_to_order()
returns trigger as $$
begin
  if new.status = 'completed' then
    update orders set status = 'completed', updated_at = now() where id = new.order_id;
  elsif new.status = 'cancelled' then
    update orders set status = 'pickup_pending', updated_at = now() where id = new.order_id;
  end if;
  return new;
end;
$$ language plpgsql security definer;

drop trigger if exists trigger_sync_logistics_to_order on logistics;
create trigger trigger_sync_logistics_to_order
after update on logistics
for each row
when (old.status is distinct from new.status)
execute function sync_logistics_to_order();

-- ============================================================
-- 11. TRANSACTIONS TABLE (Phase 10)
-- ============================================================
create table if not exists transactions (
  id uuid primary key default gen_random_uuid(),
  order_id uuid references orders(id) on delete restrict unique, -- one transaction per order
  farmer_id uuid references farmers(id) on delete cascade,
  buyer_id uuid references farmers(id) on delete cascade,
  amount double precision not null,
  platform_fee double precision not null default 0,
  logistics_fee double precision not null default 0,
  net_farmer_earning double precision not null,
  payment_mode text not null default 'manual', -- manual, bank_transfer, upi, cash
  payment_status text not null default 'pending', -- pending, processing, completed, failed, cancelled
  settlement_reference text,
  notes text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

alter table transactions enable row level security;
create index if not exists idx_transactions_farmer_id on transactions(farmer_id);
create index if not exists idx_transactions_buyer_id on transactions(buyer_id);
create index if not exists idx_transactions_order_id on transactions(order_id);
create index if not exists idx_transactions_payment_status on transactions(payment_status);

drop trigger if exists set_transactions_updated_at on transactions;
create trigger set_transactions_updated_at
before update on transactions
for each row execute function set_updated_at();

-- RLS: Farmers see own earnings, Buyers see own payments, Admins see all
drop policy if exists "Users can view own transactions" on transactions;
create policy "Users can view own transactions"
  on transactions for select
  using (
    farmer_id::text = current_setting('request.jwt.claims', true)::json->>'sub'
    or buyer_id::text = current_setting('request.jwt.claims', true)::json->>'sub'
    or (select role from farmers where id::text = current_setting('request.jwt.claims', true)::json->>'sub') = 'admin'
  );

drop policy if exists "Admins can manage transactions" on transactions;
create policy "Admins can manage transactions"
  on transactions for all
  using (
    (select role from farmers where id::text = current_setting('request.jwt.claims', true)::json->>'sub') = 'admin'
  );

-- Allow farmers to insert transactions (for auto-creation from their completed orders)
drop policy if exists "Users can insert own transactions" on transactions;
create policy "Users can insert own transactions"
  on transactions for insert
  with check (
    farmer_id::text = current_setting('request.jwt.claims', true)::json->>'sub'
    or (select role from farmers where id::text = current_setting('request.jwt.claims', true)::json->>'sub') = 'admin'
  );

-- Function to auto-create a transaction when an order is completed
create or replace function auto_create_transaction()
returns trigger as $$
declare
  v_amount double precision;
  v_platform_fee double precision;
  v_logistics_fee double precision;
  v_net double precision;
  v_listing_id uuid;
begin
  -- Only fire when order transitions to 'completed'
  if new.status = 'completed' and (old.status is distinct from new.status) then
    -- Check if transaction already exists for this order
    if exists (select 1 from transactions where order_id = new.id) then
      return new;
    end if;

    -- Get the offered_price from the order as the transaction amount
    v_amount := new.offered_price;
    v_platform_fee := round((v_amount * 0.05)::numeric, 2); -- 5% platform fee
    v_logistics_fee := round((v_amount * 0.03)::numeric, 2); -- 3% logistics fee
    v_net := round((v_amount - v_platform_fee - v_logistics_fee)::numeric, 2);

    insert into transactions (order_id, farmer_id, buyer_id, amount, platform_fee, logistics_fee, net_farmer_earning)
    values (new.id, new.farmer_id, new.buyer_id, v_amount, v_platform_fee, v_logistics_fee, v_net);
  end if;

  return new;
end;
$$ language plpgsql security definer;

drop trigger if exists trigger_auto_create_transaction on orders;
create trigger trigger_auto_create_transaction
after update on orders
for each row execute function auto_create_transaction();

-- ============================================================
-- 12. NOTIFICATIONS TABLE (Phase 11)
-- ============================================================
create table if not exists notifications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references farmers(id) on delete cascade,
  title text not null,
  message text not null,
  notification_type text not null, -- listing_approved, listing_rejected, order_received, order_accepted, order_rejected, logistics_assigned, pickup_started, delivery_completed, payment_processing, payment_completed, system_alert
  reference_id text,
  reference_type text, -- listing, order, logistics, transaction, system
  is_read boolean not null default false,
  metadata jsonb,
  created_at timestamptz default now()
);

alter table notifications enable row level security;
create index if not exists idx_notifications_user_id on notifications(user_id);
create index if not exists idx_notifications_type on notifications(notification_type);
create index if not exists idx_notifications_is_read on notifications(is_read);
create index if not exists idx_notifications_created_at on notifications(created_at desc);

-- RLS: Users can only see and update their own notifications
drop policy if exists "Users can view own notifications" on notifications;
create policy "Users can view own notifications"
  on notifications for select
  using (
    user_id::text = current_setting('request.jwt.claims', true)::json->>'sub'
    or (select role from farmers where id::text = current_setting('request.jwt.claims', true)::json->>'sub') = 'admin'
  );

drop policy if exists "Users can update own notifications" on notifications;
create policy "Users can update own notifications"
  on notifications for update
  using (
    user_id::text = current_setting('request.jwt.claims', true)::json->>'sub'
  );

drop policy if exists "Users can delete own notifications" on notifications;
create policy "Users can delete own notifications"
  on notifications for delete
  using (
    user_id::text = current_setting('request.jwt.claims', true)::json->>'sub'
  );

-- Allow system/triggers to insert notifications (security definer functions handle this)
drop policy if exists "System can insert notifications" on notifications;
create policy "System can insert notifications"
  on notifications for insert
  with check (true);

-- ── Helper: Insert a notification ────────────────────────────────────────────
create or replace function create_notification(
  p_user_id uuid,
  p_title text,
  p_message text,
  p_type text,
  p_ref_id text default null,
  p_ref_type text default null
)
returns void
language plpgsql
security definer
as $$
begin
  insert into notifications (user_id, title, message, notification_type, reference_id, reference_type)
  values (p_user_id, p_title, p_message, p_type, p_ref_id, p_ref_type);
end;
$$;

-- ── Auto-notify on order status changes ──────────────────────────────────────
create or replace function notify_order_status_change()
returns trigger as $$
begin
  if new.status = 'accepted' and old.status = 'requested' then
    perform create_notification(new.farmer_id, 'Order Accepted', 'You accepted an order. Assign a pickup to proceed.', 'order_accepted', new.id::text, 'order');
  elsif new.status = 'rejected' and old.status = 'requested' then
    perform create_notification(new.farmer_id, 'Order Rejected', 'An order request was rejected.', 'order_rejected', new.id::text, 'order');
  elsif new.status = 'completed' then
    perform create_notification(new.farmer_id, 'Order Completed', 'An order has been completed. Check your earnings.', 'delivery_completed', new.id::text, 'order');
  end if;
  return new;
end;
$$ language plpgsql security definer;

drop trigger if exists trigger_notify_order_status on orders;
create trigger trigger_notify_order_status
after update on orders
for each row
when (old.status is distinct from new.status)
execute function notify_order_status_change();

-- ── Auto-notify on listing moderation ────────────────────────────────────────
create or replace function notify_listing_moderation()
returns trigger as $$
begin
  if new.status = 'approved' and old.status = 'pending' then
    perform create_notification(new.farmer_id, 'Listing Approved', 'Your listing has been approved and is now live on the marketplace.', 'listing_approved', new.id::text, 'listing');
  elsif new.status = 'rejected' and old.status = 'pending' then
    perform create_notification(new.farmer_id, 'Listing Rejected', 'Your listing was rejected. Please review and resubmit.', 'listing_rejected', new.id::text, 'listing');
  end if;
  return new;
end;
$$ language plpgsql security definer;

drop trigger if exists trigger_notify_listing_moderation on listings;
create trigger trigger_notify_listing_moderation
after update on listings
for each row
when (old.status is distinct from new.status)
execute function notify_listing_moderation();

-- ── Auto-notify on logistics changes ─────────────────────────────────────────
create or replace function notify_logistics_change()
returns trigger as $$
declare
  v_farmer_id uuid;
begin
  select farmer_id into v_farmer_id from orders where id = new.order_id;

  if tg_op = 'INSERT' then
    perform create_notification(v_farmer_id, 'Pickup Assigned', 'A pickup has been assigned for your order.', 'logistics_assigned', new.id::text, 'logistics');
  elsif new.status = 'in_transit' and old.status is distinct from new.status then
    perform create_notification(v_farmer_id, 'Pickup Started', 'Your biomass is now in transit.', 'pickup_started', new.id::text, 'logistics');
  elsif new.status = 'completed' and old.status is distinct from new.status then
    perform create_notification(v_farmer_id, 'Delivery Completed', 'Delivery has been completed successfully.', 'delivery_completed', new.id::text, 'logistics');
  end if;
  return new;
end;
$$ language plpgsql security definer;

drop trigger if exists trigger_notify_logistics_change on logistics;
create trigger trigger_notify_logistics_change
after insert or update on logistics
for each row execute function notify_logistics_change();

-- ── Auto-notify on payment changes ───────────────────────────────────────────
create or replace function notify_payment_change()
returns trigger as $$
begin
  if new.payment_status = 'processing' and old.payment_status = 'pending' then
    perform create_notification(new.farmer_id, 'Payment Processing', 'Your payment settlement is being processed.', 'payment_processing', new.id::text, 'transaction');
  elsif new.payment_status = 'completed' and old.payment_status = 'processing' then
    perform create_notification(new.farmer_id, 'Payment Completed', 'Your payment has been settled successfully!', 'payment_completed', new.id::text, 'transaction');
  end if;
  return new;
end;
$$ language plpgsql security definer;

drop trigger if exists trigger_notify_payment_change on transactions;
create trigger trigger_notify_payment_change
after update on transactions
for each row
when (old.payment_status is distinct from new.payment_status)
execute function notify_payment_change();

-- ── Enable Supabase Realtime on notifications ────────────────────────────────
alter publication supabase_realtime add table notifications;


