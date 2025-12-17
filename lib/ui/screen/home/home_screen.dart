import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../service/notification_service.dart';
import 'package:submate_core/submate_core.dart';
import 'package:submate_data/submate_data.dart';

import '../../../view_model/home/dashboard_view_model.dart';
import '../../../view_model/profile/profile_view_model.dart';
import '../../../view_model/subscription/subscription_view_model.dart';
import '../add/add_subscription_screen.dart';
import '../detail/subscription_detail_screen.dart';
import '../login_screen.dart';
import '../profile/create_profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeData();
    });
  }

  Future<void> _initializeData() async {
    // 알림 권한 요청
    final granted = await AppNotificationService.instance.requestPermission();

    // 권한 허용 시 테스트 알림
    // if (granted) {
    //   await AppNotificationService.instance.showTestNotification();
    // }

    // 데이터 로드
    if (!mounted) return;
    context.read<SubscriptionViewModel>().loadSubscriptions();
    context.read<DashboardViewModel>().loadDashboard();
    context.read<ProfileViewModel>().loadProfile();
  }

  Future<void> _refresh() async {
    await context.read<SubscriptionViewModel>().loadSubscriptions();
    await context.read<DashboardViewModel>().loadDashboard();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer<ProfileViewModel>(
          builder: (context, profileVm, _) {
            if (profileVm.isLoading) {
              return const Text('로딩 중...', style: AppTextStyles.titleMedium);
            }
            final user = context.read<SubmateDataService>().currentUser;
            final fallback = user?.email?.split('@').first ?? '사용자';
            final nickname = profileVm.profile?.nickname?.trim().isNotEmpty == true ? profileVm.profile!.nickname! : fallback;
            return Text('$nickname님의 구독 생활', style: AppTextStyles.titleLarge);
          },
        ),
        centerTitle: false,
        actions: [
          PopupMenuButton<_ProfileMenuAction>(
            icon: const Icon(Icons.account_circle),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            onSelected: (action) async {
              switch (action) {
                case _ProfileMenuAction.editProfile:
                  await Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const CreateProfileScreen()),
                  );
                  if (mounted) context.read<ProfileViewModel>().loadProfile();
                  break;
                case _ProfileMenuAction.logout:
                  await context.read<SubmateDataService>().signOut();
                  if (!mounted) return;
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
                  );
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: _ProfileMenuAction.editProfile,
                child: Text('프로필 수정', style: AppTextStyles.bodyMedium),
              ),
              PopupMenuItem(
                value: _ProfileMenuAction.logout,
                child: Text('로그아웃', style: AppTextStyles.bodyMedium.copyWith(color: Colors.redAccent)),
              ),
            ],
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Consumer<DashboardViewModel>(
                  builder: (context, dashboardVm, _) {
                    if (dashboardVm.isLoading) {
                      return const SizedBox(
                        height: 140,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    final summary = dashboardVm.summary;
                    return _SummaryCard(
                      totalExpense: summary?.totalMonthlyExpense ?? 0,
                      categoryPercentages: dashboardVm.categoryPercentages,
                    );
                  },
                ),
                const SizedBox(height: 24),
                Consumer<SubscriptionViewModel>(
                  builder: (context, subscriptionVm, _) {
                    return Row(
                      children: [
                        const Text('내 구독', style: AppTextStyles.headlineSmall),
                        const SizedBox(width: 4),
                        Text(
                          '(${subscriptionVm.subscriptions.length})',
                          style: AppTextStyles.bodyMedium.copyWith(color: Colors.grey),
                        ),
                        const Spacer(),
                        DropdownButton<SortType>(
                          value: subscriptionVm.sortType,
                          style: AppTextStyles.bodySmall.copyWith(color: Colors.black87),
                          items: const [
                            DropdownMenuItem(value: SortType.date, child: Text('날짜순')),
                            DropdownMenuItem(value: SortType.price, child: Text('가격순')),
                          ],
                          onChanged: (type) {
                            if (type != null) subscriptionVm.setSortType(type);
                          },
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 8),
                Consumer<SubscriptionViewModel>(
                  builder: (context, subscriptionVm, _) {
                    if (subscriptionVm.isLoading) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 32),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    final items = subscriptionVm.subscriptions;
                    if (items.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 32),
                        child: Center(
                          child: Text(
                            '등록된 구독이 없습니다. + 버튼으로 추가해보세요.',
                            style: AppTextStyles.bodyMedium.copyWith(color: Colors.grey),
                          ),
                        ),
                      );
                    }
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final sub = items[index];
                        return _SubscriptionCard(
                          subscription: sub,
                          onTap: () async {
                            await Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => SubscriptionDetailScreen(subscriptionId: sub.id),
                              ),
                            );
                            if (mounted) _refresh();
                          },
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final subscriptionVm = context.read<SubscriptionViewModel>();
          await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => AddSubscriptionScreen(subscriptionViewModel: subscriptionVm),
            ),
          );
          if (mounted) _refresh();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final int totalExpense;
  final Map<String, double> categoryPercentages;

  const _SummaryCard({
    required this.totalExpense,
    required this.categoryPercentages,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('이번 달 예상 지출', style: AppTextStyles.caption),
                  const SizedBox(height: 8),
                  Text(
                    CurrencyUtils.formatKRW(totalExpense),
                    style: AppTextStyles.price,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 120,
              height: 120,
              child: categoryPercentages.isEmpty
                  ? const Center(child: Text('데이터 없음', style: AppTextStyles.labelSmall))
                  : PieChart(
                      PieChartData(
                        sections: _buildSections(),
                        sectionsSpace: 2,
                        centerSpaceRadius: 24,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  List<PieChartSectionData> _buildSections() {
    final colors = [Colors.blue, Colors.red, Colors.green, Colors.orange, Colors.purple];
    final sections = <PieChartSectionData>[];
    int i = 0;
    categoryPercentages.forEach((cat, value) {
      sections.add(
        PieChartSectionData(
          value: value,
          color: colors[i % colors.length],
          radius: 40,
          title: '',
        ),
      );
      i++;
    });
    return sections;
  }
}

class _SubscriptionCard extends StatelessWidget {
  final Subscription subscription;
  final VoidCallback onTap;

  const _SubscriptionCard({
    required this.subscription,
    required this.onTap,
  });

  String _formatBillingInfo(Subscription sub) {
    if (sub.billingCycle == BillingCycle.yearly) {
      final month = sub.billingMonth ?? 1;
      return '매년 $month월 ${sub.billingDay}일';
    }
    return '매월 ${sub.billingDay}일';
  }

  @override
  Widget build(BuildContext context) {
    final color = Color(
      int.tryParse(subscription.colorHex.replaceFirst('#', '0xff')) ?? 0xff303f9f,
    );

    return InkWell(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: color.withOpacity(0.2),
                child: Text(
                  subscription.serviceName.isNotEmpty ? subscription.serviceName[0] : '?',
                  style: AppTextStyles.titleMedium.copyWith(color: color),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(subscription.serviceName, style: AppTextStyles.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      _formatBillingInfo(subscription),
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                CurrencyUtils.formatKRW(subscription.price),
                style: AppTextStyles.priceSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _ProfileMenuAction { editProfile, logout }
