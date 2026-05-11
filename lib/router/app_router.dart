import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/auth_provider.dart';
import '../providers/farmer_profile_provider.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/onboarding/onboarding_screen.dart';
import '../screens/dashboard/main_layout_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/profile/edit_profile_screen.dart';
import '../screens/field_list_screen.dart';
import '../screens/pricing/pricing_estimation_screen.dart';
import '../screens/pricing/pricing_history_screen.dart';
import '../screens/listings/create_listing_screen.dart';
import '../screens/listings/my_listings_screen.dart';
import '../screens/listings/listing_details_screen.dart';
import '../screens/listings/listing_success_screen.dart';
import '../screens/listings/edit_listing_screen.dart';
import '../screens/listings/listing_analytics_screen.dart';
import '../screens/admin/admin_dashboard_screen.dart';
import '../screens/admin/listing_review_screen.dart';
import '../screens/orders/deals_screen.dart';
import '../screens/orders/order_details_screen.dart';
import '../screens/logistics/logistics_dashboard_screen.dart';
import '../screens/logistics/assign_pickup_screen.dart';
import '../screens/logistics/logistics_details_screen.dart';
import '../screens/logistics/delivery_completion_screen.dart';
import '../models/listing_model.dart';
import '../models/order_model.dart';
import '../models/logistics_model.dart';
import '../models/transaction_model.dart';
import '../screens/payments/earnings_dashboard_screen.dart';
import '../screens/payments/transaction_history_screen.dart';
import '../screens/payments/transaction_details_screen.dart';
import '../screens/payments/settlement_management_screen.dart';
import '../screens/notifications/notifications_screen.dart';
import '../screens/notifications/notification_details_screen.dart';
import '../screens/notifications/notification_settings_screen.dart';
import '../models/notification_model.dart';
import '../screens/settings/language_settings_screen.dart';

// ── Admin guard ───────────────────────────────────────────────────────────────
/// Wraps a screen and blocks non-admins with a 403 page.
class _AdminGuard extends ConsumerWidget {
  final Widget child;
  const _AdminGuard({required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    if (user == null) return const SizedBox.shrink();
    final role = user['role'] as String? ?? 'farmer';
    if (role != 'admin') {
      return Scaffold(
        backgroundColor: const Color(0xFF0d0d0d),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_rounded, color: Colors.redAccent, size: 64),
              const SizedBox(height: 16),
              const Text('Access Denied',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Admin access required.',
                  style: TextStyle(color: Colors.white54)),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go('/dashboard'),
                child: const Text('Go to Dashboard'),
              ),
            ],
          ),
        ),
      );
    }
    return child;
  }
}

// ── Router ────────────────────────────────────────────────────────────────────
final routerProvider = Provider<GoRouter>((ref) {
  final user = ref.watch(currentUserProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final isLoggedIn = user != null;
      final path = state.uri.path;

      // Not signed in → force to login
      if (!isLoggedIn) {
        if (path == '/login' || path == '/register') return null;
        return '/login';
      }

      // Signed in but landing on auth pages → route by role
      if (path == '/login' || path == '/register') {
        final role = user['role'] as String? ?? 'farmer';
        return role == 'admin' ? '/admin-dashboard' : '/dashboard';
      }

      return null;
    },
    routes: [
      // ── Auth ────────────────────────────────────────────────────────────
      GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen()),
      GoRoute(
          path: '/register',
          builder: (context, state) => const RegisterScreen()),

      // ── Farmer ──────────────────────────────────────────────────────────
      GoRoute(
          path: '/onboarding',
          builder: (context, state) => const OnboardingScreen()),
      GoRoute(
          path: '/dashboard',
          builder: (context, state) => const MainLayoutScreen()),
      GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfileScreen()),
      GoRoute(
          path: '/edit-profile',
          builder: (context, state) => const EditProfileScreen()),
      GoRoute(
          path: '/home',
          builder: (context, state) => const FieldListScreen()),
      GoRoute(
          path: '/pricing',
          builder: (context, state) => const PricingEstimationScreen()),
      GoRoute(
          path: '/pricing-history',
          builder: (context, state) => const PricingHistoryScreen()),
      GoRoute(
          path: '/create-listing',
          builder: (context, state) => const CreateListingScreen()),
      GoRoute(
          path: '/my-listings',
          builder: (context, state) => const MyListingsScreen()),
      GoRoute(
          path: '/listing-details',
          builder: (context, state) {
            final listing = state.extra as ListingModel;
            return ListingDetailsScreen(listing: listing);
          }),
      GoRoute(
          path: '/edit-listing',
          builder: (context, state) {
            final listing = state.extra as ListingModel;
            return EditListingScreen(listing: listing);
          }),
      GoRoute(
          path: '/listing-analytics',
          builder: (context, state) => const ListingAnalyticsScreen()),
      GoRoute(
          path: '/listing-success',
          builder: (context, state) => const ListingSuccessScreen()),
      GoRoute(
          path: '/deals',
          builder: (context, state) => const DealsScreen()),
      GoRoute(
          path: '/order-details',
          builder: (context, state) {
            return OrderDetailsScreen(order: state.extra as dynamic);
          }),
      GoRoute(
          path: '/logistics-dashboard',
          builder: (context, state) => const LogisticsDashboardScreen()),
      GoRoute(
          path: '/assign-pickup',
          builder: (context, state) {
            final order = state.extra as OrderModel;
            return AssignPickupScreen(order: order);
          }),
      GoRoute(
          path: '/logistics-details',
          builder: (context, state) {
            final logistics = state.extra as LogisticsModel;
            return LogisticsDetailsScreen(initialLogistics: logistics);
          }),
      GoRoute(
          path: '/delivery-completion',
          builder: (context, state) {
            final logistics = state.extra as LogisticsModel;
            return DeliveryCompletionScreen(logistics: logistics);
          }),

      // ── Payments & Earnings (Phase 10) ─────────────────────────────────
      GoRoute(
          path: '/earnings',
          builder: (context, state) => const EarningsDashboardScreen()),
      GoRoute(
          path: '/transaction-history',
          builder: (context, state) => const TransactionHistoryScreen()),
      GoRoute(
          path: '/transaction-details',
          builder: (context, state) {
            final transaction = state.extra as TransactionModel;
            return TransactionDetailsScreen(transaction: transaction);
          }),
      GoRoute(
          path: '/settlement-management',
          builder: (context, state) => const SettlementManagementScreen()),

      // ── Notifications (Phase 11) ──────────────────────────────────────────
      GoRoute(
          path: '/notifications',
          builder: (context, state) => const NotificationsScreen()),
      GoRoute(
          path: '/notification-details',
          builder: (context, state) {
            final notification = state.extra as NotificationModel;
            return NotificationDetailsScreen(notification: notification);
          }),
      GoRoute(
          path: '/notification-settings',
          builder: (context, state) => const NotificationSettingsScreen()),

      // ── Settings (Phase 13) ───────────────────────────────────────────────
      GoRoute(
          path: '/language-settings',
          builder: (context, state) => const LanguageSettingsScreen()),

      // ── Admin (role-guarded) ─────────────────────────────────────────────
      GoRoute(
        path: '/admin-dashboard',
        builder: (context, state) =>
            const _AdminGuard(child: AdminDashboardScreen()),
      ),
      GoRoute(
        path: '/admin/review',
        builder: (context, state) {
          final listing = state.extra as ListingModel;
          return _AdminGuard(
            child: ListingReviewScreen(listing: listing),
          );
        },
      ),
    ],
  );
});

// ── Post-login route helper ───────────────────────────────────────────────────
/// Fetches profile then decides: /admin-dashboard (admin), /dashboard (onboarded farmer), or /onboarding.
Future<String> getPostLoginRoute(WidgetRef ref, String farmerId) async {
  try {
    await ref.read(farmerProfileProvider.notifier).loadProfile(farmerId);
    final farmer = ref.read(farmerProfileProvider).valueOrNull;
    if (farmer != null) {
      if (farmer.role == 'admin') return '/admin-dashboard';
      return farmer.isOnboarded ? '/dashboard' : '/onboarding';
    }
    return '/onboarding';
  } catch (_) {
    return '/onboarding';
  }
}
