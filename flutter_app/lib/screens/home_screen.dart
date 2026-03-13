import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../data/places_data.dart';
import '../models/place.dart';
import '../widgets/app_network_image.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenPlace,
    required this.onOpenExplore,
    required this.onOpenPlanner,
    required this.onOpenNotifications,
    required this.onOpenAiChat,
  });

  final ValueChanged<String> onOpenPlace;
  final VoidCallback onOpenExplore;
  final VoidCallback onOpenPlanner;
  final VoidCallback onOpenNotifications;
  final VoidCallback onOpenAiChat;

  List<Place> _placesByIds(List<String> ids) {
    final byId = <String, Place>{
      for (final place in placesData) place.id: place,
    };
    return ids.map((id) => byId[id]).whereType<Place>().toList();
  }

  @override
  Widget build(BuildContext context) {
    final featuredPlaces = _placesByIds(<String>[
      '1',
      '2',
      '3',
      '4',
      '5',
      '6',
      '7',
      '8',
    ]);

    final popularInTaraz = _placesByIds(<String>['1', '2', '5', '6']);

    final historicalHighlights = placesData
        .where((place) => place.category == 'Тарихи орындар')
        .take(6)
        .toList();

    final natureAndParks = placesData
        .where(
          (place) =>
              place.category == 'Табиғат және саябақтар' ||
              place.category == 'Отбасылық орындар',
        )
        .take(6)
        .toList();

    final categories = <_CategoryItem>[
      const _CategoryItem(name: 'Тарих', icon: Icons.explore_outlined),
      const _CategoryItem(name: 'Табиғат', icon: Icons.terrain_outlined),
      const _CategoryItem(name: 'Демалыс', icon: Icons.weekend_outlined),
      const _CategoryItem(name: 'Қону', icon: Icons.hotel_outlined),
      const _CategoryItem(name: 'Сауда', icon: Icons.shopping_bag_outlined),
    ];

    final quickActions = <_QuickActionItem>[
      _QuickActionItem(
        label: 'Сапар жоспары',
        icon: Icons.route,
        onTap: onOpenPlanner,
      ),
      _QuickActionItem(
        label: 'Заттар тізімі',
        icon: Icons.checklist,
        onTap: onOpenPlanner,
      ),
      _QuickActionItem(
        label: 'AI чат-бот',
        icon: Icons.smart_toy_outlined,
        onTap: onOpenAiChat,
      ),
      _QuickActionItem(
        label: 'Карта/іздеу',
        icon: Icons.map_outlined,
        onTap: onOpenExplore,
      ),
    ];

    return ColoredBox(
      color: AppColors.gray50,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.fromLTRB(20, 48, 20, 24),
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(40),
                ),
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
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Row(
                          children: <Widget>[
                            Container(
                              width: 48,
                              height: 48,
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.emerald100,
                                  width: 2,
                                ),
                              ),
                              child: ClipOval(
                                child: const AppNetworkImage(
                                  url:
                                      'https://upload.wikimedia.org/wikipedia/commons/b/b1/Taraz_city_kazakhstan.jpg',
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  'Жамбыл Journey',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.gray500,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Тараз сапар жоспарлаушысы',
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: AppColors.gray900,
                                    fontWeight: FontWeight.w700,
                                    height: 1.1,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: onOpenNotifications,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            color: AppColors.gray50,
                            shape: BoxShape.circle,
                          ),
                          child: Stack(
                            children: <Widget>[
                              const Center(
                                child: Icon(
                                  Icons.notifications_none,
                                  color: AppColors.gray600,
                                  size: 20,
                                ),
                              ),
                              Positioned(
                                top: 9,
                                right: 10,
                                child: Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: AppColors.red500,
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: AppColors.white,
                                      width: 2,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.gray50,
                      border: Border.all(color: AppColors.gray100),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const TextField(
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray900,
                      ),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Қай жерге барғыңыз келеді?',
                        hintStyle: TextStyle(color: AppColors.gray400),
                        contentPadding: EdgeInsets.fromLTRB(16, 12, 16, 12),
                        prefixIcon: Icon(
                          Icons.search,
                          color: AppColors.emerald600,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 80,
                    child: Row(
                      children: List<Widget>.generate(quickActions.length, (
                        index,
                      ) {
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: index == quickActions.length - 1 ? 0 : 8,
                            ),
                            child: _QuickActionCard(item: quickActions[index]),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Санаттар',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.gray900,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: categories
                    .map(
                      (category) => GestureDetector(
                        onTap: onOpenExplore,
                        child: Column(
                          children: <Widget>[
                            Container(
                              width: 56,
                              height: 56,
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
                              child: Icon(
                                category.icon,
                                color: AppColors.emerald600,
                                size: 24,
                              ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: 64,
                              child: Text(
                                category.name,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.gray600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 28),
            _HorizontalPlacesSection(
              title: 'Ұсынылған орындар',
              places: featuredPlaces,
              onOpenPlace: onOpenPlace,
              onSeeAll: onOpenExplore,
              cardWidth: 272,
              cardImageHeight: 150,
              descriptionLines: 2,
            ),
            const SizedBox(height: 8),
            _HorizontalPlacesSection(
              title: 'Тараздағы танымал орындар',
              places: popularInTaraz,
              onOpenPlace: onOpenPlace,
              onSeeAll: onOpenExplore,
              cardWidth: 232,
              cardImageHeight: 128,
              descriptionLines: 2,
            ),
            const SizedBox(height: 8),
            _HorizontalPlacesSection(
              title: 'Тарихи таңдаулар',
              places: historicalHighlights,
              onOpenPlace: onOpenPlace,
              onSeeAll: onOpenExplore,
              cardWidth: 232,
              cardImageHeight: 128,
              descriptionLines: 2,
            ),
            const SizedBox(height: 8),
            _HorizontalPlacesSection(
              title: 'Табиғат және саябақтар',
              places: natureAndParks,
              onOpenPlace: onOpenPlace,
              onSeeAll: onOpenExplore,
              cardWidth: 232,
              cardImageHeight: 128,
              descriptionLines: 2,
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.emerald600,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const <BoxShadow>[
                    BoxShadow(
                      color: Color(0x3DA7F3D0),
                      blurRadius: 16,
                      offset: Offset(0, 8),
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
                          shape: BoxShape.circle,
                          color: Color(0x1AFFFFFF),
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Text(
                          'Алдағы сапарыңыз',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Тараз бағытына дайындалуға 3 күн қалды.',
                          style: TextStyle(
                            color: Color(0xFFCCF7E8),
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 16),
                        GestureDetector(
                          onTap: onOpenPlanner,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: const <BoxShadow>[
                                BoxShadow(
                                  color: Color(0x1F000000),
                                  blurRadius: 8,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Icon(
                                  Icons.calendar_month,
                                  size: 16,
                                  color: AppColors.emerald600,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Жоспарды ашу',
                                  style: TextStyle(
                                    color: AppColors.emerald600,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HorizontalPlacesSection extends StatelessWidget {
  const _HorizontalPlacesSection({
    required this.title,
    required this.places,
    required this.onOpenPlace,
    required this.onSeeAll,
    required this.cardWidth,
    required this.cardImageHeight,
    required this.descriptionLines,
  });

  final String title;
  final List<Place> places;
  final ValueChanged<String> onOpenPlace;
  final VoidCallback onSeeAll;
  final double cardWidth;
  final double cardImageHeight;
  final int descriptionLines;

  @override
  Widget build(BuildContext context) {
    if (places.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.gray900,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onSeeAll,
                child: const Text(
                  'Барлығы',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.emerald600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: cardImageHeight + 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemBuilder: (context, index) {
              final place = places[index];
              return _HomePlacePreviewCard(
                place: place,
                width: cardWidth,
                imageHeight: cardImageHeight,
                descriptionLines: descriptionLines,
                onTap: () => onOpenPlace(place.id),
              );
            },
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemCount: places.length,
          ),
        ),
      ],
    );
  }
}

class _HomePlacePreviewCard extends StatelessWidget {
  const _HomePlacePreviewCard({
    required this.place,
    required this.width,
    required this.imageHeight,
    required this.descriptionLines,
    required this.onTap,
  });

  final Place place;
  final double width;
  final double imageHeight;
  final int descriptionLines;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: width,
        child: DecoratedBox(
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(
                height: imageHeight,
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: <Widget>[
                      AppNetworkImage(urls: place.images),
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xE6FFFFFF),
                            borderRadius: BorderRadius.circular(999),
                            boxShadow: const <BoxShadow>[
                              BoxShadow(
                                color: Color(0x1F000000),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              const Icon(
                                Icons.star,
                                size: 12,
                                color: AppColors.yellow500,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                place.rating.toStringAsFixed(1),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.gray800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 10,
                        bottom: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xE6059669),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            place.category,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: AppColors.white,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      place.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.gray900,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      place.shortDescription,
                      maxLines: descriptionLines,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.35,
                        color: AppColors.gray600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({required this.item});

  final _QuickActionItem item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.gray100),
          boxShadow: const <BoxShadow>[
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(item.icon, size: 20, color: AppColors.emerald600),
              const SizedBox(height: 6),
              Text(
                item.label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.gray600,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActionItem {
  const _QuickActionItem({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
}

class _CategoryItem {
  const _CategoryItem({required this.name, required this.icon});

  final String name;
  final IconData icon;
}
