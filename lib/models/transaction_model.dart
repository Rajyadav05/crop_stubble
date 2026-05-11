import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

enum PaymentStatus {
  pending,
  processing,
  completed,
  failed,
  cancelled
}

extension PaymentStatusExtension on PaymentStatus {
  String get displayName {
    switch (this) {
      case PaymentStatus.pending:
        return 'Pending';
      case PaymentStatus.processing:
        return 'Processing';
      case PaymentStatus.completed:
        return 'Completed';
      case PaymentStatus.failed:
        return 'Failed';
      case PaymentStatus.cancelled:
        return 'Cancelled';
    }
  }
}

enum PaymentMode {
  manual,
  bank_transfer,
  upi,
  cash
}

extension PaymentModeExtension on PaymentMode {
  String get displayName {
    switch (this) {
      case PaymentMode.manual:
        return 'Manual';
      case PaymentMode.bank_transfer:
        return 'Bank Transfer';
      case PaymentMode.upi:
        return 'UPI';
      case PaymentMode.cash:
        return 'Cash';
    }
  }
}

@freezed
class TransactionModel with _$TransactionModel {
  const factory TransactionModel({
    required String id,
    @JsonKey(name: 'order_id') required String orderId,
    @JsonKey(name: 'farmer_id') required String farmerId,
    @JsonKey(name: 'buyer_id') required String buyerId,
    required double amount,
    @JsonKey(name: 'platform_fee') required double platformFee,
    @JsonKey(name: 'logistics_fee') required double logisticsFee,
    @JsonKey(name: 'net_farmer_earning') required double netFarmerEarning,
    @JsonKey(name: 'payment_mode') required PaymentMode paymentMode,
    @JsonKey(name: 'payment_status') required PaymentStatus paymentStatus,
    @JsonKey(name: 'settlement_reference') String? settlementReference,
    String? notes,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) => _$TransactionModelFromJson(json);
}
