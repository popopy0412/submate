import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/subscription_member.dart';

/// 구독 멤버(파티원) 관련 데이터 접근 책임
class SubscriptionMemberRepository {
  final SupabaseClient _client;

  SubscriptionMemberRepository({required SupabaseClient client}) : _client = client;

  /// 특정 구독의 모든 멤버 조회
  Future<List<SubscriptionMember>> getMembersBySubscriptionId(String subscriptionId) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return [];

    // 구독 소유자 확인
    final subscription = await _client.from('subscriptions').select('owner_id').eq('id', subscriptionId).eq('owner_id', userId).maybeSingle();

    if (subscription == null) return [];

    final response = await _client.from('subscription_members').select().eq('subscription_id', subscriptionId).order('created_at', ascending: true);

    return (response as List).map((json) => SubscriptionMember.fromJson(json)).toList();
  }

  /// 멤버 추가
  Future<SubscriptionMember> createMember({
    required String subscriptionId,
    required String memberName,
    required int shareAmount,
  }) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('로그인이 필요합니다.');
    }

    // 구독 소유자 확인
    final subscription = await _client.from('subscriptions').select('owner_id').eq('id', subscriptionId).eq('owner_id', userId).maybeSingle();

    if (subscription == null) {
      throw Exception('구독 서비스를 찾을 수 없거나 권한이 없습니다.');
    }

    final member = {
      'subscription_id': subscriptionId,
      'member_name': memberName,
      'share_amount': shareAmount,
      'is_paid': false,
    };

    final response = await _client.from('subscription_members').insert(member).select().single();

    return SubscriptionMember.fromJson(response);
  }

  /// 멤버 수정
  Future<SubscriptionMember> updateMember({
    required String memberId,
    String? memberName,
    int? shareAmount,
    bool? isPaid,
  }) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('로그인이 필요합니다.');
    }

    final updates = <String, dynamic>{};
    if (memberName != null) updates['member_name'] = memberName;
    if (shareAmount != null) updates['share_amount'] = shareAmount;
    if (isPaid != null) updates['is_paid'] = isPaid;

    // 구독 소유자 확인을 위해 subscription 조인
    final response = await _client.from('subscription_members').update(updates).eq('id', memberId).select().single();

    // 소유자 확인
    final member = SubscriptionMember.fromJson(response);
    final subscription = await _client.from('subscriptions').select('owner_id').eq('id', member.subscriptionId).eq('owner_id', userId).maybeSingle();

    if (subscription == null) {
      throw Exception('권한이 없습니다.');
    }

    return member;
  }

  /// 멤버 삭제
  Future<void> deleteMember(String memberId) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('로그인이 필요합니다.');
    }

    // 소유자 확인을 위해 먼저 조회
    final memberResponse = await _client.from('subscription_members').select('subscription_id').eq('id', memberId).maybeSingle();

    if (memberResponse == null) return;

    final subscription = await _client.from('subscriptions').select('owner_id').eq('id', memberResponse['subscription_id']).eq('owner_id', userId).maybeSingle();

    if (subscription == null) {
      throw Exception('권한이 없습니다.');
    }

    await _client.from('subscription_members').delete().eq('id', memberId);
  }

  /// 멤버 입금 상태 토글
  Future<SubscriptionMember> togglePaidStatus(String memberId) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('로그인이 필요합니다.');
    }

    // 현재 상태 조회
    final currentMember = await _client.from('subscription_members').select().eq('id', memberId).single();

    final member = SubscriptionMember.fromJson(currentMember);

    // 소유자 확인
    final subscription = await _client.from('subscriptions').select('owner_id').eq('id', member.subscriptionId).eq('owner_id', userId).maybeSingle();

    if (subscription == null) {
      throw Exception('권한이 없습니다.');
    }

    // 상태 토글
    final response = await _client.from('subscription_members').update({'is_paid': !member.isPaid}).eq('id', memberId).select().single();

    return SubscriptionMember.fromJson(response);
  }
}
