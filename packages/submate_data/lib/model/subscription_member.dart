import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_member.freezed.dart';
part 'subscription_member.g.dart';

/// 구독 멤버(파티원) 모델
@Freezed(toJson: true, fromJson: true)
class SubscriptionMember with _$SubscriptionMember {
  const factory SubscriptionMember({
    required String id,
    @JsonKey(name: 'subscription_id') required String subscriptionId,
    @JsonKey(name: 'member_name') required String memberName,
    @JsonKey(name: 'share_amount') required int shareAmount,
    @JsonKey(name: 'is_paid') @Default(false) bool isPaid,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _SubscriptionMember;

  factory SubscriptionMember.fromJson(Map<String, dynamic> json) => _$SubscriptionMemberFromJson(json);
}
