import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_model.freezed.dart';
part 'order_model.g.dart';

enum OrderStatus {
  requested,
  accepted,
  rejected,
  pickup_pending,
  completed
}

extension OrderStatusExtension on OrderStatus {
  String get displayName {
    switch (this) {
      case OrderStatus.requested:
        return 'Requested';
      case OrderStatus.accepted:
        return 'Accepted';
      case OrderStatus.rejected:
        return 'Rejected';
      case OrderStatus.pickup_pending:
        return 'Pickup Pending';
      case OrderStatus.completed:
        return 'Completed';
    }
  }
}

@freezed
class OrderModel with _$OrderModel {
  const factory OrderModel({
    required String id,
    @JsonKey(name: 'listing_id') required String listingId,
    @JsonKey(name: 'farmer_id') required String farmerId,
    @JsonKey(name: 'buyer_id') required String buyerId,
    @JsonKey(name: 'offered_price') required double offeredPrice,
    required double quantity,
    required OrderStatus status,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) => _$OrderModelFromJson(json);
}
