import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../widgets/app_network_image.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onLogout});

  final VoidCallback onLogout;

  void _showPlaceholder(BuildContext context, String label) {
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
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 48, 20, 32),
            decoration: const BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 12,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: <Widget>[
                Container(
                  width: 96,
                  height: 96,
                  padding: const EdgeInsets.all(0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.emerald100, width: 4),
                  ),
                  child: ClipOval(
                    child: const AppNetworkImage(
                      url:
                          'https://upload.wikimedia.org/wikipedia/commons/b/b1/Taraz_city_kazakhstan.jpg',
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Саяхатшы профилі',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    color: AppColors.gray900,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'demo@zhambyljourney.kz',
                  style: TextStyle(fontSize: 14, color: AppColors.gray500),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.only(top: 24),
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: AppColors.gray100)),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      _ProfileStat(value: '8', label: 'БАРДЫ'),
                      _Divider(),
                      _ProfileStat(value: '3', label: 'САҚТАЛДЫ'),
                      _Divider(),
                      _ProfileStat(value: '5', label: 'ЖОСПАР'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 104),
              children: <Widget>[
                _MenuSection(
                  items: <_MenuItemData>[
                    const _MenuItemData(
                      icon: Icons.person_outline,
                      label: 'Аккаунт баптаулары',
                      iconColor: AppColors.emerald600,
                    ),
                    const _MenuItemData(
                      icon: Icons.notifications_none,
                      label: 'Хабарламалар',
                      iconColor: AppColors.emerald600,
                    ),
                    const _MenuItemData(
                      icon: Icons.shield_outlined,
                      label: 'Қауіпсіздік және құпиялылық',
                      iconColor: AppColors.emerald600,
                    ),
                  ],
                  onTap: (item) => _showPlaceholder(context, item.label),
                ),
                const SizedBox(height: 24),
                _MenuSection(
                  items: <_MenuItemData>[
                    const _MenuItemData(
                      icon: Icons.info_outline,
                      label: 'Жоба туралы',
                      description: 'Қосымша және команда',
                      iconColor: AppColors.blue600,
                    ),
                  ],
                  onTap: (item) => _showPlaceholder(context, item.label),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 56,
                  child: ElevatedButton(
                    onPressed: onLogout,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.red50,
                      foregroundColor: AppColors.red600,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Icon(Icons.logout, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Шығу',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            color: AppColors.gray900,
            height: 1,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppColors.gray500,
            letterSpacing: 0.7,
          ),
        ),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 32, color: AppColors.gray200);
  }
}

class _MenuSection extends StatelessWidget {
  const _MenuSection({required this.items, required this.onTap});

  final List<_MenuItemData> items;
  final ValueChanged<_MenuItemData> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Column(
        children: List<Widget>.generate(items.length, (index) {
          final item = items[index];
          return InkWell(
            onTap: () => onTap(item),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: index == items.length - 1
                    ? null
                    : const Border(
                        bottom: BorderSide(color: Color(0xFFF9FAFB)),
                      ),
              ),
              child: Row(
                children: <Widget>[
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.gray50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(item.icon, size: 20, color: item.iconColor),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          item.label,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: AppColors.gray700,
                          ),
                        ),
                        if (item.description != null) ...<Widget>[
                          const SizedBox(height: 2),
                          Text(
                            item.description!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.gray400,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: AppColors.gray400,
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _MenuItemData {
  const _MenuItemData({
    required this.icon,
    required this.label,
    required this.iconColor,
    this.description,
  });

  final IconData icon;
  final String label;
  final String? description;
  final Color iconColor;
}
