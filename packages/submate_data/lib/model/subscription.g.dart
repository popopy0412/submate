// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionImpl _$$SubscriptionImplFromJson(Map<String, dynamic> json) =>
    _$SubscriptionImpl(
      id: json['id'] as String,
      ownerId: json['owner_id'] as String,
      serviceName: json['service_name'] as String,
      price: (json['price'] as num).toInt(),
      billingDay: (json['billing_day'] as num).toInt(),
      billingMonth: (json['billing_month'] as num?)?.toInt(),
      billingCycle:
          $enumDecodeNullable(_$BillingCycleEnumMap, json['billing_cycle']) ??
              BillingCycle.monthly,
      category: json['category'] as String?,
      colorHex: json['color_hex'] as String? ?? '#000000',
      memo: json['memo'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$SubscriptionImplToJson(_$SubscriptionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'owner_id': instance.ownerId,
      'service_name': instance.serviceName,
      'price': instance.price,
      'billing_day': instance.billingDay,
      'billing_month': instance.billingMonth,
      'billing_cycle': _$BillingCycleEnumMap[instance.billingCycle]!,
      'category': instance.category,
      'color_hex': instance.colorHex,
      'memo': instance.memo,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$BillingCycleEnumMap = {
  BillingCycle.monthly: 'monthly',
  BillingCycle.yearly: 'yearly',
};
