// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionMemberImpl _$$SubscriptionMemberImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionMemberImpl(
      id: json['id'] as String,
      subscriptionId: json['subscription_id'] as String,
      memberName: json['member_name'] as String,
      shareAmount: (json['share_amount'] as num).toInt(),
      isPaid: json['is_paid'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$SubscriptionMemberImplToJson(
        _$SubscriptionMemberImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'subscription_id': instance.subscriptionId,
      'member_name': instance.memberName,
      'share_amount': instance.shareAmount,
      'is_paid': instance.isPaid,
      'created_at': instance.createdAt.toIso8601String(),
    };
