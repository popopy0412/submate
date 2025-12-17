import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription.freezed.dart';
part 'subscription.g.dart';

/// 결제 주기
enum BillingCycle {
  @JsonValue('monthly')
  monthly,
  @JsonValue('yearly')
  yearly,
}

/// 구독 서비스 모델
@Freezed(toJson: true, fromJson: true)
class Subscription with _$Subscription {
  const factory Subscription({
    required String id,
    @JsonKey(name: 'owner_id') required String ownerId,
    @JsonKey(name: 'service_name') required String serviceName,
    required int price,
    @JsonKey(name: 'billing_day') required int billingDay,
    @JsonKey(name: 'billing_month') int? billingMonth, // 매년 결제 시 월 (1~12)
    @JsonKey(name: 'billing_cycle') @Default(BillingCycle.monthly) BillingCycle billingCycle,
    String? category,
    @JsonKey(name: 'color_hex') @Default('#000000') String colorHex,
    String? memo,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _Subscription;

  factory Subscription.fromJson(Map<String, dynamic> json) => _$SubscriptionFromJson(json);
}
