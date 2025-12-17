import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/subscription.dart';

/// 구독 서비스 관련 데이터 접근 책임
class SubscriptionRepository {
  final SupabaseClient _client;

  SubscriptionRepository({required SupabaseClient client}) : _client = client;

  /// 내가 소유한 모든 구독 서비스 조회
  Future<List<Subscription>> getMySubscriptions() async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return [];

    final response = await _client.from('subscriptions').select().eq('owner_id', userId).order('created_at', ascending: false);

    return (response as List).map((json) => Subscription.fromJson(json)).toList();
  }

  /// 구독 서비스 추가
  Future<Subscription> createSubscription({
    required String serviceName,
    required int price,
    required int billingDay,
    int? billingMonth,
    String billingCycle = 'monthly',
    String? category,
    String? colorHex,
    String? memo,
  }) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('로그인이 필요합니다.');
    }

    final subscription = {
      'owner_id': userId,
      'service_name': serviceName,
      'price': price,
      'billing_day': billingDay,
      'billing_month': billingMonth,
      'billing_cycle': billingCycle,
      'category': category,
      'color_hex': colorHex ?? '#000000',
      'memo': memo,
    };

    final response = await _client.from('subscriptions').insert(subscription).select().single();

    return Subscription.fromJson(response);
  }

  /// 구독 서비스 수정
  Future<Subscription> updateSubscription({
    required String subscriptionId,
    String? serviceName,
    int? price,
    int? billingDay,
    int? billingMonth,
    String? billingCycle,
    String? category,
    String? colorHex,
    String? memo,
  }) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('로그인이 필요합니다.');
    }

    final updates = <String, dynamic>{};
    if (serviceName != null) updates['service_name'] = serviceName;
    if (price != null) updates['price'] = price;
    if (billingDay != null) updates['billing_day'] = billingDay;
    if (billingMonth != null) updates['billing_month'] = billingMonth;
    if (billingCycle != null) updates['billing_cycle'] = billingCycle;
    if (category != null) updates['category'] = category;
    if (colorHex != null) updates['color_hex'] = colorHex;
    if (memo != null) updates['memo'] = memo;

    final response = await _client
        .from('subscriptions')
        .update(updates)
        .eq('id', subscriptionId)
        .eq('owner_id', userId) // 소유자만 수정 가능
        .select()
        .single();

    return Subscription.fromJson(response);
  }

  /// 구독 서비스 삭제
  Future<void> deleteSubscription(String subscriptionId) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('로그인이 필요합니다.');
    }

    await _client.from('subscriptions').delete().eq('id', subscriptionId).eq('owner_id', userId); // 소유자만 삭제 가능
  }

  /// 특정 구독 서비스 조회
  Future<Subscription?> getSubscriptionById(String subscriptionId) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return null;

    final response = await _client.from('subscriptions').select().eq('id', subscriptionId).eq('owner_id', userId).maybeSingle();

    if (response == null) return null;
    return Subscription.fromJson(response);
  }
}
