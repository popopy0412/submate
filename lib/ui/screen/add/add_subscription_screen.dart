import 'package:flutter/material.dart';
import 'package:submate_data/submate_data.dart';

import '../../../view_model/subscription/subscription_view_model.dart';

class AddSubscriptionScreen extends StatefulWidget {
  final SubscriptionViewModel subscriptionViewModel;

  const AddSubscriptionScreen({
    super.key,
    required this.subscriptionViewModel,
  });

  @override
  State<AddSubscriptionScreen> createState() => _AddSubscriptionScreenState();
}

class _AddSubscriptionScreenState extends State<AddSubscriptionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _serviceNameController = TextEditingController();
  final _priceController = TextEditingController();
  int _billingDay = DateTime.now().day.clamp(1, 28);
  int _billingMonth = DateTime.now().month; // 매년 결제 시 월
  BillingCycle _cycle = BillingCycle.monthly;
  String? _category;
  String _colorHex = '#303F9F';
  bool _isOwner = true;
  int _memberCount = 1;
  bool _isSaving = false;

  /// 해당 월의 최대 일수 반환
  int _maxDaysInMonth(int month) {
    // 윤년 고려 안함 (2월은 28일로 고정)
    const daysInMonth = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
    return daysInMonth[month - 1];
  }

  /// 결제일 유효성 검사 및 조정
  void _adjustBillingDay() {
    final maxDays = _cycle == BillingCycle.yearly
        ? _maxDaysInMonth(_billingMonth)
        : 31; // 매월은 31일까지 허용 (실제 알림 시 조정됨)
    if (_billingDay > maxDays) {
      setState(() => _billingDay = maxDays);
    }
  }

  @override
  void dispose() {
    _serviceNameController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _onSave() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    try {
      final price = int.parse(_priceController.text.replaceAll(',', ''));
      await widget.subscriptionViewModel.createSubscription(
        serviceName: _serviceNameController.text.trim(),
        price: price,
        billingDay: _billingDay,
        billingMonth: _cycle == BillingCycle.yearly ? _billingMonth : null,
        billingCycle: _cycle,
        category: _category,
        colorHex: _colorHex,
        memo: null,
        isOwner: _isOwner,
        memberCount: _isOwner ? _memberCount : null,
      );
      if (!mounted) return;
      Navigator.of(context).pop(true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('구독이 추가되었습니다.')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('저장 실패: $e')),
      );
    } finally {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('구독 추가'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '서비스명',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _serviceNameController,
                    decoration: const InputDecoration(
                      hintText: '예: Netflix, YouTube Premium',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return '서비스명을 입력해주세요.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '금액',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _priceController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      suffixText: '원',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return '금액을 입력해주세요.';
                      }
                      if (int.tryParse(v.replaceAll(',', '')) == null) {
                        return '숫자만 입력해주세요.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '결제 주기',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ToggleButtons(
                    isSelected: [
                      _cycle == BillingCycle.monthly,
                      _cycle == BillingCycle.yearly,
                    ],
                    onPressed: (index) {
                      setState(() {
                        _cycle = index == 0 ? BillingCycle.monthly : BillingCycle.yearly;
                        _adjustBillingDay();
                      });
                    },
                    children: const [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Text('매월'),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Text('매년'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // 매년 결제 시 월 선택
                  if (_cycle == BillingCycle.yearly) ...[
                    const Text(
                      '결제 월',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<int>(
                      value: _billingMonth,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                      items: List.generate(
                        12,
                        (index) => DropdownMenuItem(
                          value: index + 1,
                          child: Text('${index + 1}월'),
                        ),
                      ),
                      onChanged: (v) {
                        if (v == null) return;
                        setState(() {
                          _billingMonth = v;
                          _adjustBillingDay();
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                  ],
                  const Text(
                    '결제일',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<int>(
                    value: _billingDay,
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      helperText: _cycle == BillingCycle.yearly
                          ? '$_billingMonth월은 최대 ${_maxDaysInMonth(_billingMonth)}일까지'
                          : null,
                    ),
                    items: List.generate(
                      _cycle == BillingCycle.yearly ? _maxDaysInMonth(_billingMonth) : 31,
                      (index) => DropdownMenuItem(
                        value: index + 1,
                        child: Text('${index + 1}일'),
                      ),
                    ),
                    onChanged: (v) {
                      if (v == null) return;
                      setState(() {
                        _billingDay = v;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '카테고리',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      'OTT',
                      '음악',
                      '쇼핑',
                      '생산성',
                      '기타',
                    ]
                        .map(
                          (c) => ChoiceChip(
                            label: Text(c),
                            selected: _category == c,
                            onSelected: (selected) {
                              setState(() {
                                _category = selected ? c : null;
                              });
                            },
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '카드 색상',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      '#303F9F',
                      '#D32F2F',
                      '#388E3C',
                      '#FBC02D',
                      '#7B1FA2',
                    ].map((hex) {
                      final color = Color(
                        int.parse(hex.replaceFirst('#', '0xff')),
                      );
                      final selected = _colorHex == hex;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _colorHex = hex;
                          });
                        },
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: selected
                                ? Border.all(color: Colors.black, width: 2)
                                : null,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Text(
                        '내가 결제자(방장)입니다',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      Switch(
                        value: _isOwner,
                        onChanged: (v) {
                          setState(() {
                            _isOwner = v;
                          });
                        },
                      ),
                    ],
                  ),
                  if (_isOwner) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Text('파티원 수'),
                        const SizedBox(width: 16),
                        DropdownButton<int>(
                          value: _memberCount,
                          items: List.generate(
                            5,
                            (index) => DropdownMenuItem(
                              value: index + 1,
                              child: Text('${index + 1}명'),
                            ),
                          ),
                          onChanged: (v) {
                            if (v == null) return;
                            setState(() {
                              _memberCount = v;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: _isSaving ? null : _onSave,
              child: _isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('저장하기'),
            ),
          ),
        ),
      ),
    );
  }
}
