import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <_NotificationItem>[
      const _NotificationItem(
        title: 'Сізге ұсыныс',
        message:
            'Осы аптада Айша бибі кесенесіне сұраныс жоғары. Баруға ыңғайлы уақыт: таңертең.',
        icon: Icons.explore,
        time: 'Қазір',
      ),
      const _NotificationItem(
        title: 'Саяхат кеңесі',
        message: 'Талас Алатауына кешке барсаңыз, жеңіл жылы киім ала барыңыз.',
        icon: Icons.tips_and_updates_outlined,
        time: '2 сағат бұрын',
      ),
      const _NotificationItem(
        title: 'Еске салу',
        message:
            'Сіз Меркі шатқалын сақтадыңыз. Осы демалысқа жоспарға қосып қойыңыз.',
        icon: Icons.bookmark_border,
        time: '5 сағат бұрын',
      ),
      const _NotificationItem(
        title: 'Маусымдық ұсыныс',
        message:
            'Көктем мезгілі Тараз орталық саябағы мен жақын тарихи бағыттарға өте қолайлы.',
        icon: Icons.wb_sunny_outlined,
        time: 'Кеше',
      ),
      const _NotificationItem(
        title: 'Жақын бағыт',
        message:
            'Қарахан кесенесі сақталған орындарыңызға жақын. Ұсынылатын уақыт: 1-2 сағат.',
        icon: Icons.location_on_outlined,
        time: 'Кеше',
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.gray50,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: <Widget>[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(24),
                ),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 12,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: <Widget>[
                  GestureDetector(
                    onTap: () => Navigator.of(context).maybePop(),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: AppColors.gray50,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.chevron_left,
                        color: AppColors.gray700,
                        size: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Хабарламалар',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: AppColors.gray900,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(18),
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.emerald50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            item.icon,
                            color: AppColors.emerald600,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                item.title,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.gray900,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item.message,
                                style: const TextStyle(
                                  fontSize: 13,
                                  height: 1.35,
                                  color: AppColors.gray600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                item.time,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppColors.gray400,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 12),
                itemCount: items.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationItem {
  const _NotificationItem({
    required this.title,
    required this.message,
    required this.icon,
    required this.time,
  });

  final String title;
  final String message;
  final IconData icon;
  final String time;
}
