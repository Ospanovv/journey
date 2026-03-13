import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class PlannerScreen extends StatefulWidget {
  const PlannerScreen({super.key});

  @override
  State<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends State<PlannerScreen> {
  String _activeTab = 'Маршрут';
  final Set<int> _packedItems = <int>{0};

  final List<String> _packingItems = <String>[
    'Жеке куәлік / Паспорт',
    'Жаяу жүруге ыңғайлы аяқ киім',
    'Фотоаппарат',
    'Жеңіл сырт киім (тауға)',
  ];

  void _showPlaceholder(String label) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$label функциясы демо режимінде.')));
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.gray50,
      child: Column(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.fromLTRB(20, 48, 20, 24),
            decoration: const BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 12,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  'Сапар жоспарлаушы',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    color: AppColors.gray900,
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.gray100,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: <String>['Маршрут', 'Заттар', 'Бюджет']
                        .map(
                          (tab) => Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => _activeTab = tab),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 180),
                                curve: Curves.easeOut,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: _activeTab == tab
                                      ? AppColors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: _activeTab == tab
                                      ? const <BoxShadow>[
                                          BoxShadow(
                                            color: Color(0x14000000),
                                            blurRadius: 6,
                                            offset: Offset(0, 2),
                                          ),
                                        ]
                                      : null,
                                ),
                                child: Text(
                                  tab,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: _activeTab == tab
                                        ? AppColors.emerald600
                                        : AppColors.gray500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 104),
              child: _buildTabContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_activeTab) {
      case 'Заттар':
        return _buildPackingTab();
      case 'Бюджет':
        return _buildBudgetTab();
      case 'Маршрут':
      default:
        return _buildItineraryTab();
    }
  }

  Widget _buildItineraryTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '1-күн: Тарихи Тараз',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.gray900,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '12 қазан 2026',
                    style: TextStyle(fontSize: 14, color: AppColors.gray500),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () => _showPlaceholder('Белсенділік қосу'),
              child: const Text(
                '+ Белсенділік қосу',
                style: TextStyle(
                  color: AppColors.emerald600,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.only(left: 24),
          decoration: const BoxDecoration(
            border: Border(
              left: BorderSide(color: AppColors.emerald100, width: 2),
            ),
          ),
          child: Column(
            children: const <Widget>[
              _TimelineCard(
                time: '10:00',
                title: 'Қарахан кесенесі',
                subtitle: 'Тарихи кесенені аралау.',
              ),
              SizedBox(height: 24),
              _TimelineCard(
                time: '13:00',
                title: 'Түскі ас',
                subtitle: 'Ұлттық асханадан бешбармақ пен шай.',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPackingTab() {
    final packedCount = _packedItems.length;
    final totalCount = 10;
    final progress = packedCount / totalCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.emerald50,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: <Widget>[
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Жиналу барысы',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF065F46),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '10 заттың 3-еуі дайын',
                      style: TextStyle(color: Color(0xFF047857), fontSize: 14),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 48,
                height: 48,
                child: Stack(
                  fit: StackFit.expand,
                  children: <Widget>[
                    CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 4,
                      backgroundColor: AppColors.emerald200,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.emerald600,
                      ),
                    ),
                    const Center(
                      child: Text(
                        '30%',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 11,
                          color: Color(0xFF047857),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.gray100),
          ),
          child: Column(
            children: List<Widget>.generate(_packingItems.length, (index) {
              final item = _packingItems[index];
              final checked = _packedItems.contains(index);
              return InkWell(
                onTap: () {
                  setState(() {
                    if (checked) {
                      _packedItems.remove(index);
                    } else {
                      _packedItems.add(index);
                    }
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: checked
                              ? AppColors.emerald600
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: checked
                                ? AppColors.emerald600
                                : AppColors.gray300,
                          ),
                        ),
                        child: checked
                            ? const Icon(
                                Icons.check,
                                size: 14,
                                color: AppColors.white,
                              )
                            : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          item,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: checked
                                ? AppColors.gray400
                                : AppColors.gray700,
                            decoration: checked
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () => _showPlaceholder('Жаңа зат қосу'),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.gray200,
                style: BorderStyle.solid,
                width: 2,
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(Icons.add, size: 20, color: AppColors.gray500),
                SizedBox(width: 8),
                Text(
                  'Жаңа зат қосу',
                  style: TextStyle(
                    color: AppColors.gray500,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBudgetTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.gray100),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: Color(0x14000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Stack(
            children: <Widget>[
              Positioned(
                right: -40,
                top: -40,
                child: Container(
                  width: 128,
                  height: 128,
                  decoration: const BoxDecoration(
                    color: AppColors.emerald50,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Column(
                children: <Widget>[
                  const Text(
                    'Жалпы бюджет',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '220 000 ₸',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      color: AppColors.gray900,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: 0.58,
                      minHeight: 8,
                      backgroundColor: AppColors.gray100,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.emerald500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        'Жұмсалды: 128 000 ₸',
                        style: TextStyle(
                          color: AppColors.gray500,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        'Қалды: 92 000 ₸',
                        style: TextStyle(
                          color: AppColors.gray500,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const Text(
          'Шығындар',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: AppColors.gray900,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 12),
        ...const <_ExpenseCard>[
          _ExpenseCard(
            name: 'Taraz Plaza Hotel',
            categoryDate: 'Қону • 10 қазан',
            amount: '85 000 ₸',
            icon: Icons.hotel,
          ),
          _ExpenseCard(
            name: 'Ұлттық асхана',
            categoryDate: 'Тамақ • 11 қазан',
            amount: '26 000 ₸',
            icon: Icons.restaurant,
          ),
          _ExpenseCard(
            name: 'Көлік және кіру билеті',
            categoryDate: 'Сапар • 12 қазан',
            amount: '17 000 ₸',
            icon: Icons.directions_car,
          ),
        ],
      ],
    );
  }
}

class _TimelineCard extends StatelessWidget {
  const _TimelineCard({
    required this.time,
    required this.title,
    required this.subtitle,
  });

  final String time;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        Positioned(
          left: -31,
          top: 4,
          child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: AppColors.emerald600,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.white, width: 4),
            ),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.gray100),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: Color(0x14000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                time,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.emerald600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.gray900,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 14, color: AppColors.gray500),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ExpenseCard extends StatelessWidget {
  const _ExpenseCard({
    required this.name,
    required this.categoryDate,
    required this.amount,
    required this.icon,
  });

  final String name;
  final String categoryDate;
  final String amount;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.gray100),
          boxShadow: const <BoxShadow>[
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: <Widget>[
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.gray50,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Icon(icon, size: 22, color: AppColors.gray600),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.gray900,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    categoryDate,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.gray500,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              amount,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: AppColors.gray900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
