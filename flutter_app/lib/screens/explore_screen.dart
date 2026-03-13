import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../data/places_data.dart';
import '../models/place.dart';
import '../services/places_api.dart';
import '../widgets/app_icon_button.dart';
import '../widgets/app_network_image.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key, required this.onOpenPlace});

  final ValueChanged<String> onOpenPlace;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _activeCategory = 'Барлығы';
  bool _loading = true;
  List<Place> _places = <Place>[];

  @override
  void initState() {
    super.initState();
    _loadPlaces();
  }

  Future<void> _loadPlaces() async {
    setState(() => _loading = true);

    final places = _activeCategory == 'Барлығы'
        ? await PlacesApi.getPlaces()
        : await PlacesApi.getPlacesByCategory(_activeCategory);

    if (!mounted) {
      return;
    }

    setState(() {
      _places = places;
      _loading = false;
    });
  }

  void _onCategoryTap(String category) {
    if (category == _activeCategory) {
      return;
    }
    setState(() => _activeCategory = category);
    _loadPlaces();
  }

  void _showPlaceholder(String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label функциясы әзірге демо режимінде.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allFilters = <String>['Барлығы', ...categories];

    return ColoredBox(
      color: AppColors.gray50,
      child: Column(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.fromLTRB(20, 48, 20, 16),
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
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Expanded(
                      child: Text(
                        'Орындарды зерттеу',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          color: AppColors.gray900,
                        ),
                      ),
                    ),
                    Row(
                      children: <Widget>[
                        AppIconButton(
                          icon: Icons.search,
                          iconSize: 18,
                          borderColor: AppColors.gray100,
                          onTap: () => _showPlaceholder('Іздеу'),
                        ),
                        const SizedBox(width: 8),
                        AppIconButton(
                          icon: Icons.tune,
                          iconSize: 18,
                          borderColor: AppColors.gray100,
                          onTap: () => _showPlaceholder('Сүзгі'),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 42,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: allFilters.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final category = allFilters[index];
                      final selected = category == _activeCategory;
                      return GestureDetector(
                        onTap: () => _onCategoryTap(category),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeOut,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.emerald600
                                : AppColors.gray100,
                            borderRadius: BorderRadius.circular(999),
                            boxShadow: selected
                                ? const <BoxShadow>[
                                    BoxShadow(
                                      color: Color(0x66A7F3D0),
                                      blurRadius: 8,
                                      offset: Offset(0, 2),
                                    ),
                                  ]
                                : null,
                          ),
                          child: Text(
                            category,
                            style: TextStyle(
                              color: selected
                                  ? AppColors.white
                                  : AppColors.gray600,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _loading
                ? ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 104),
                    itemBuilder: (context, index) => Container(
                      height: 256,
                      decoration: BoxDecoration(
                        color: AppColors.gray200,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: AppColors.gray100),
                      ),
                    ),
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 20),
                    itemCount: 3,
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 104),
                    children: <Widget>[
                      Text(
                        '${_places.length} орын табылды',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.gray500,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (_places.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 64),
                          child: Column(
                            children: const <Widget>[_EmptyExploreState()],
                          ),
                        )
                      else
                        ..._places.map((place) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: GestureDetector(
                              onTap: () => widget.onOpenPlace(place.id),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(color: AppColors.gray100),
                                  boxShadow: const <BoxShadow>[
                                    BoxShadow(
                                      color: Color(0x14000000),
                                      blurRadius: 10,
                                      offset: Offset(0, 3),
                                    ),
                                  ],
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    SizedBox(
                                      height: 224,
                                      child: Stack(
                                        fit: StackFit.expand,
                                        children: <Widget>[
                                          AppNetworkImage(urls: place.images),
                                          const DecoratedBox(
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                begin: Alignment.bottomCenter,
                                                end: Alignment.topCenter,
                                                colors: <Color>[
                                                  Color(0x80000000),
                                                  Colors.transparent,
                                                  Colors.transparent,
                                                ],
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            top: 16,
                                            left: 16,
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 12,
                                                    vertical: 6,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: const Color(0xF2FFFFFF),
                                                borderRadius:
                                                    BorderRadius.circular(999),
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
                                                    size: 14,
                                                    color: AppColors.yellow500,
                                                  ),
                                                  const SizedBox(width: 6),
                                                  Text(
                                                    place.rating
                                                        .toStringAsFixed(1),
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: AppColors.gray800,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            bottom: 16,
                                            left: 16,
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 12,
                                                    vertical: 6,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: const Color(0xF2059669),
                                                borderRadius:
                                                    BorderRadius.circular(999),
                                              ),
                                              child: Text(
                                                place.category,
                                                style: const TextStyle(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppColors.white,
                                                  letterSpacing: 0.7,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Text(
                                            place.name,
                                            style: const TextStyle(
                                              fontSize: 19,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.gray900,
                                              height: 1.2,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Row(
                                            children: <Widget>[
                                              const Icon(
                                                Icons.location_on,
                                                size: 16,
                                                color: AppColors.emerald600,
                                              ),
                                              const SizedBox(width: 6),
                                              Expanded(
                                                child: Text(
                                                  place.address,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    color: AppColors.gray500,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 12),
                                          Text(
                                            place.shortDescription,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              height: 1.45,
                                              color: AppColors.gray600,
                                            ),
                                          ),
                                          const SizedBox(height: 16),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 8,
                                            ),
                                            decoration: BoxDecoration(
                                              color: AppColors.gray50,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border: Border.all(
                                                color: AppColors.gray100,
                                              ),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: <Widget>[
                                                const Icon(
                                                  Icons.schedule,
                                                  size: 14,
                                                  color: AppColors.emerald600,
                                                ),
                                                const SizedBox(width: 6),
                                                Text(
                                                  place.recommendedTime,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: AppColors.gray600,
                                                  ),
                                                ),
                                              ],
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
                        }),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _EmptyExploreState extends StatelessWidget {
  const _EmptyExploreState();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          width: 64,
          height: 64,
          decoration: const BoxDecoration(
            color: AppColors.gray100,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.tune, color: AppColors.gray400, size: 24),
        ),
        const SizedBox(height: 16),
        const Text(
          'Орын табылмады',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.gray900,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Басқа санатты таңдап көріңіз.',
          style: TextStyle(fontSize: 14, color: AppColors.gray500),
        ),
      ],
    );
  }
}
