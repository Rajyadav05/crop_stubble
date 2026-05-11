// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransactionModelImpl _$$TransactionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TransactionModelImpl(
      id: json['id'] as String,
      orderId: json['order_id'] as String,
      farmerId: json['farmer_id'] as String,
      buyerId: json['buyer_id'] as String,
      amount: (json['amount'] as num).toDouble(),
      platformFee: (json['platform_fee'] as num).toDouble(),
      logisticsFee: (json['logistics_fee'] as num).toDouble(),
      netFarmerEarning: (json['net_farmer_earning'] as num).toDouble(),
      paymentMode: $enumDecode(_$PaymentModeEnumMap, json['payment_mode']),
      paymentStatus:
          $enumDecode(_$PaymentStatusEnumMap, json['payment_status']),
      settlementReference: json['settlement_reference'] as String?,
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$TransactionModelImplToJson(
        _$TransactionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order_id': instance.orderId,
      'farmer_id': instance.farmerId,
      'buyer_id': instance.buyerId,
      'amount': instance.amount,
      'platform_fee': instance.platformFee,
      'logistics_fee': instance.logisticsFee,
      'net_farmer_earning': instance.netFarmerEarning,
      'payment_mode': _$PaymentModeEnumMap[instance.paymentMode]!,
      'payment_status': _$PaymentStatusEnumMap[instance.paymentStatus]!,
      'settlement_reference': instance.settlementReference,
      'notes': instance.notes,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

const _$PaymentModeEnumMap = {
  PaymentMode.manual: 'manual',
  PaymentMode.bank_transfer: 'bank_transfer',
  PaymentMode.upi: 'upi',
  PaymentMode.cash: 'cash',
};

const _$PaymentStatusEnumMap = {
  PaymentStatus.pending: 'pending',
  PaymentStatus.processing: 'processing',
  PaymentStatus.completed: 'completed',
  PaymentStatus.failed: 'failed',
  PaymentStatus.cancelled: 'cancelled',
};
