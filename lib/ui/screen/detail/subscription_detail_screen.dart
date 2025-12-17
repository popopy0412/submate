import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:submate_core/submate_core.dart';
import 'package:submate_data/submate_data_service.dart';

import '../../../view_model/subscription/subscription_detail_view_model.dart';

class SubscriptionDetailScreen extends StatelessWidget {
  final String subscriptionId;

  const SubscriptionDetailScreen({
    super.key,
    required this.subscriptionId,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) {
        final dataService = context.read<SubmateDataService>();
        return SubscriptionDetailViewModel(
          subscriptionRepository: dataService.subscriptionRepository,
          memberRepository: dataService.subscriptionMemberRepository,
          subscriptionId: subscriptionId,
        )..loadData();
      },
      child: const _SubscriptionDetailView(),
    );
  }
}

class _SubscriptionDetailView extends StatelessWidget {
  const _SubscriptionDetailView();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SubscriptionDetailViewModel>();

    if (vm.isLoading || vm.subscription == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final subscription = vm.subscription!;
    final color = Color(
      int.tryParse(subscription.colorHex.replaceFirst('#', '0xff')) ?? 0xff303f9f,
    );

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 160,
            backgroundColor: color,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.of(context).pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: Text(
                subscription.serviceName,
                style: AppTextStyles.titleLarge.copyWith(color: Colors.white),
              ),
              background: Container(
                padding: const EdgeInsets.only(left: 16, right: 16, bottom: 56),
                alignment: Alignment.bottomLeft,
                child: Text(
                  CurrencyUtils.formatKRW(subscription.price),
                  style: AppTextStyles.priceSmall.copyWith(color: Colors.white70),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('정보', style: AppTextStyles.headlineSmall),
                  const SizedBox(height: 8),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('결제일', style: AppTextStyles.titleSmall),
                    subtitle: Text('매월 ${subscription.billingDay}일', style: AppTextStyles.bodyMedium),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('카테고리', style: AppTextStyles.titleSmall),
                    subtitle: Text(subscription.category ?? '기타', style: AppTextStyles.bodyMedium),
                  ),
                  const Divider(),
                  Row(
                    children: [
                      const Text('함께 보는 멤버', style: AppTextStyles.headlineSmall),
                      const Spacer(),
                      const Text('내가 결제자', style: AppTextStyles.bodySmall),
                      Switch(
                        value: vm.isOwner,
                        onChanged: vm.toggleIsOwner,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _MemberList(
                    members: vm.members,
                    onTogglePaid: vm.toggleMemberPaidStatus,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '총 ${CurrencyUtils.formatKRW(subscription.price)} / ${vm.memberCount}명 = 인당 ${CurrencyUtils.formatKRW(vm.perPersonAmount)}',
                    style: AppTextStyles.caption,
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: () => _showAddMemberDialog(context, vm),
                      icon: const Icon(Icons.person_add),
                      label: const Text('멤버 추가', style: AppTextStyles.labelLarge),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _showEditDialog(context, vm),
                          child: const Text('수정하기', style: AppTextStyles.labelLarge),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextButton(
                          onPressed: () => _onDelete(context, vm),
                          child: Text('삭제하기', style: AppTextStyles.labelLarge.copyWith(color: Colors.red)),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: MediaQuery.of(context).viewPadding.bottom + 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _onDelete(BuildContext context, SubscriptionDetailViewModel vm) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('삭제할까요?', style: AppTextStyles.headlineSmall),
        content: const Text('이 구독과 관련된 멤버 정보가 모두 삭제됩니다.', style: AppTextStyles.bodyMedium),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('취소', style: AppTextStyles.labelLarge),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text('삭제', style: AppTextStyles.labelLarge.copyWith(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirm != true) return;

    final success = await vm.deleteSubscription();
    if (!context.mounted) return;
    Navigator.of(context).pop(success);
  }

  Future<void> _showAddMemberDialog(BuildContext context, SubscriptionDetailViewModel vm) async {
    final nameController = TextEditingController();
    final amountController = TextEditingController(text: vm.perPersonAmount.toString());

    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('멤버 추가', style: AppTextStyles.headlineSmall),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              style: AppTextStyles.bodyLarge,
              decoration: const InputDecoration(
                labelText: '이름',
                labelStyle: AppTextStyles.bodyMedium,
              ),
            ),
            TextField(
              controller: amountController,
              style: AppTextStyles.bodyLarge,
              decoration: const InputDecoration(
                labelText: '분담 금액',
                labelStyle: AppTextStyles.bodyMedium,
              ),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('취소', style: AppTextStyles.labelLarge),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text('추가', style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary)),
          ),
        ],
      ),
    );

    if (ok == true) {
      final name = nameController.text.trim().isEmpty ? '멤버' : nameController.text.trim();
      final share = int.tryParse(amountController.text) ?? 0;
      await vm.addMember(memberName: name, shareAmount: share);
    }
  }

  Future<void> _showEditDialog(BuildContext context, SubscriptionDetailViewModel vm) async {
    final subscription = vm.subscription!;
    final nameController = TextEditingController(text: subscription.serviceName);
    final priceController = TextEditingController(text: subscription.price.toString());
    int billingDay = subscription.billingDay;
    String? category = subscription.category;

    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('구독 수정', style: AppTextStyles.headlineSmall),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  style: AppTextStyles.bodyLarge,
                  decoration: const InputDecoration(
                    labelText: '서비스 이름',
                    labelStyle: AppTextStyles.bodyMedium,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceController,
                  style: AppTextStyles.bodyLarge,
                  decoration: const InputDecoration(
                    labelText: '결제 금액',
                    labelStyle: AppTextStyles.bodyMedium,
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text('결제일: ', style: AppTextStyles.bodyMedium),
                    DropdownButton<int>(
                      value: billingDay,
                      items: List.generate(31, (i) => i + 1).map((d) => DropdownMenuItem(value: d, child: Text('$d일'))).toList(),
                      onChanged: (v) {
                        if (v != null) setDialogState(() => billingDay = v);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text('카테고리: ', style: AppTextStyles.bodyMedium),
                    DropdownButton<String?>(
                      value: category,
                      hint: const Text('선택'),
                      items: ['OTT', '음악', '게임', '쇼핑', '생산성', '기타'].map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                      onChanged: (v) => setDialogState(() => category = v),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('취소', style: AppTextStyles.labelLarge),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text('저장', style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary)),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      final success = await vm.updateSubscription(
        serviceName: nameController.text.trim(),
        price: int.tryParse(priceController.text) ?? subscription.price,
        billingDay: billingDay,
        category: category,
      );
      if (!context.mounted) return;
      if (!success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('수정에 실패했습니다.')),
        );
      }
    }
  }
}

class _MemberList extends StatelessWidget {
  final List members;
  final Future<void> Function(String) onTogglePaid;

  const _MemberList({
    required this.members,
    required this.onTogglePaid,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: members.length,
      separatorBuilder: (_, __) => const Divider(height: 1, color: Colors.grey),
      itemBuilder: (context, index) {
        final member = members[index];
        return ListTile(
          title: Text(member.memberName, style: AppTextStyles.titleMedium),
          subtitle: Text(CurrencyUtils.formatKRW(member.shareAmount), style: AppTextStyles.caption),
          trailing: Checkbox(
            value: member.isPaid,
            onChanged: (_) => onTogglePaid(member.id),
          ),
        );
      },
    );
  }
}
