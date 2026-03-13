import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/place.dart';
import '../services/places_api.dart';
import '../widgets/app_network_image.dart';

class PlaceDetailsScreen extends StatefulWidget {
  const PlaceDetailsScreen({super.key, required this.placeId});

  final String placeId;

  @override
  State<PlaceDetailsScreen> createState() => _PlaceDetailsScreenState();
}

class _PlaceDetailsScreenState extends State<PlaceDetailsScreen> {
  Place? _place;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadPlace();
  }

  Future<void> _loadPlace() async {
    setState(() => _loading = true);

    final place = await PlacesApi.getPlaceById(widget.placeId);
    if (!mounted) {
      return;
    }

    setState(() {
      _place = place;
      _loading = false;
    });
  }

  void _showPlaceholder(String label) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$label функциясы демо режимінде.')));
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Scaffold(
        backgroundColor: AppColors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const <Widget>[
              SizedBox(
                width: 64,
                height: 64,
                child: CircularProgressIndicator(
                  color: AppColors.emerald500,
                  strokeWidth: 4,
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Ақпарат жүктелуде...',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.gray500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_place == null) {
      return Scaffold(
        backgroundColor: AppColors.white,
        body: Padding(
          padding: const EdgeInsets.all(32),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    color: AppColors.gray100,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.location_on_outlined,
                    size: 32,
                    color: AppColors.gray400,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Орын табылмады',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.gray800,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Сұралған орын дерекқорда жоқ немесе уақытша қолжетімсіз.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.gray500,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).pushNamedAndRemoveUntil('/app', (route) => false);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.emerald600,
                    foregroundColor: AppColors.white,
                    elevation: 8,
                    shadowColor: const Color(0x55059669),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Басты бетке оралу',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final place = _place!;
    final gallery = place.gallery.isEmpty ? place.images : place.gallery;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: <Widget>[
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(
                    height: 288,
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
                                Color(0xCC000000),
                                Color(0x33000000),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 40,
                          left: 20,
                          right: 20,
                          child: Row(
                            children: <Widget>[
                              _TopActionButton(
                                icon: Icons.chevron_left,
                                onTap: () => Navigator.of(context).maybePop(),
                              ),
                              const Spacer(),
                              _TopActionButton(
                                icon: Icons.share,
                                onTap: () => _showPlaceholder('Бөлісу'),
                              ),
                              const SizedBox(width: 12),
                              _TopActionButton(
                                icon: Icons.favorite_border,
                                onTap: () => _showPlaceholder('Сақтау'),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          left: 20,
                          right: 20,
                          bottom: 20,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.emerald500,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                    child: Text(
                                      place.category,
                                      style: const TextStyle(
                                        color: AppColors.white,
                                        fontSize: 10,
                                        letterSpacing: 0.7,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0x66000000),
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                    child: Row(
                                      children: <Widget>[
                                        const Icon(
                                          Icons.star,
                                          size: 12,
                                          color: AppColors.yellow400,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          place.rating.toStringAsFixed(1),
                                          style: const TextStyle(
                                            color: AppColors.yellow400,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                place.name,
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 32,
                                  fontWeight: FontWeight.w700,
                                  height: 1.1,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Transform.translate(
                    offset: const Offset(0, -16),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Expanded(
                                child: _InfoTile(
                                  icon: Icons.schedule,
                                  iconColor: AppColors.emerald600,
                                  label: 'Ұсынылатын уақыт',
                                  value: place.recommendedTime,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: _InfoTile(
                                  icon: Icons.navigation,
                                  iconColor: AppColors.blue600,
                                  label: 'Арақашықтық',
                                  value: place.distance,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          const _SectionTitle(title: 'Қысқаша сипаттама'),
                          const SizedBox(height: 12),
                          Text(
                            place.shortDescription,
                            style: const TextStyle(
                              fontSize: 15,
                              height: 1.6,
                              color: AppColors.gray600,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(height: 1, color: AppColors.gray100),
                          const SizedBox(height: 16),
                          const _SectionTitle(title: 'Тарихы'),
                          const SizedBox(height: 12),
                          Text(
                            place.history,
                            style: const TextStyle(
                              fontSize: 15,
                              height: 1.6,
                              color: AppColors.gray600,
                            ),
                          ),
                          const SizedBox(height: 24),
                          _PlanningSummaryCard(place: place),
                          const SizedBox(height: 20),
                          const _SectionTitle(
                            title: 'Транспорт және қалай жетуге болады',
                          ),
                          const SizedBox(height: 12),
                          _BulletedCard(
                            title: 'Транспорт түрлері',
                            items: place.transportOptions,
                          ),
                          const SizedBox(height: 10),
                          _TextCard(title: 'Жету жолы', text: place.routeInfo),
                          const SizedBox(height: 20),
                          const _SectionTitle(title: 'Қону және тамақтану'),
                          const SizedBox(height: 12),
                          _BulletedCard(
                            title: 'Қонуға болатын жерлер',
                            items: place.stayOptions,
                          ),
                          const SizedBox(height: 10),
                          _BulletedCard(
                            title: 'Тамақтанатын орындар',
                            items: place.foodPlaces,
                          ),
                          const SizedBox(height: 10),
                          _MealCard(place: place),
                          const SizedBox(height: 20),
                          const _SectionTitle(
                            title: 'Әдеп және не істеуге болады',
                          ),
                          const SizedBox(height: 12),
                          _TextCard(
                            title: 'Өзін ұстау әдебі',
                            text: place.etiquette,
                          ),
                          const SizedBox(height: 10),
                          _BulletedCard(
                            title: 'Не істеуге болады',
                            items: place.activities,
                          ),
                          const SizedBox(height: 20),
                          const _SectionTitle(
                            title: 'Байланыс және керек заттар',
                          ),
                          const SizedBox(height: 12),
                          _TextCard(
                            title: 'Кіммен байланысу керек',
                            text: place.contactPerson,
                          ),
                          const SizedBox(height: 10),
                          _TextCard(
                            title: 'Байланыс ақпараты',
                            text: place.contactInfo,
                          ),
                          const SizedBox(height: 10),
                          _BulletedCard(
                            title: 'Қажет заттар тізімі',
                            items: place.essentials,
                          ),
                          const SizedBox(height: 20),
                          const _SectionTitle(title: 'Фото галерея'),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 140,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return Container(
                                  width: 180,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: AppColors.gray100,
                                    ),
                                  ),
                                  clipBehavior: Clip.antiAlias,
                                  child: AppNetworkImage(url: gallery[index]),
                                );
                              },
                              separatorBuilder: (context, index) =>
                                  const SizedBox(width: 10),
                              itemCount: gallery.length,
                            ),
                          ),
                          const SizedBox(height: 20),
                          const _SectionTitle(title: 'Орналасуы және карта'),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.gray50,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppColors.gray100),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                const Padding(
                                  padding: EdgeInsets.only(top: 1),
                                  child: Icon(
                                    Icons.location_on,
                                    size: 20,
                                    color: AppColors.gray400,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        place.address,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: AppColors.gray800,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        place.mapInfo,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: AppColors.gray500,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${place.latitude.toStringAsFixed(4)}, ${place.longitude.toStringAsFixed(4)}',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: AppColors.gray500,
                                          fontFamily: 'monospace',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            height: 160,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppColors.gray100),
                            ),
                            clipBehavior: Clip.antiAlias,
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
                                        Color(0x66000000),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                ),
                                Center(
                                  child: Container(
                                    width: 40,
                                    height: 40,
                                    decoration: const BoxDecoration(
                                      color: AppColors.emerald600,
                                      shape: BoxShape.circle,
                                      boxShadow: <BoxShadow>[
                                        BoxShadow(
                                          color: Color(0x80059669),
                                          blurRadius: 16,
                                          offset: Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.location_on,
                                      color: AppColors.white,
                                      size: 20,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  right: 12,
                                  bottom: 12,
                                  child: GestureDetector(
                                    onTap: () => _showPlaceholder('Карта'),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xE6FFFFFF),
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                        boxShadow: const <BoxShadow>[
                                          BoxShadow(
                                            color: Color(0x1F000000),
                                            blurRadius: 6,
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        children: const <Widget>[
                                          Text(
                                            'Картаны ашу',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.gray800,
                                            ),
                                          ),
                                          SizedBox(width: 4),
                                          Icon(
                                            Icons.chevron_right,
                                            size: 14,
                                            color: AppColors.gray500,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            decoration: const BoxDecoration(
              color: AppColors.white,
              border: Border(top: BorderSide(color: AppColors.gray100)),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 20,
                  offset: Offset(0, -8),
                ),
              ],
            ),
            child: SizedBox(
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () => _showPlaceholder('Навигация'),
                icon: const Icon(Icons.navigation, size: 18),
                label: const Text(
                  'Осы жерге бағыт алу',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.emerald600,
                  foregroundColor: AppColors.white,
                  elevation: 8,
                  shadowColor: const Color(0x55059669),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopActionButton extends StatelessWidget {
  const _TopActionButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0x33FFFFFF),
          borderRadius: BorderRadius.circular(999),
          boxShadow: const <BoxShadow>[
            BoxShadow(
              color: Color(0x1F000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, color: AppColors.white, size: 22),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.gray50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gray100),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconColor == AppColors.emerald600
                  ? AppColors.emerald100
                  : AppColors.blue100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.gray500,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.7,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.gray900,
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

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.gray900,
      ),
    );
  }
}

class _TextCard extends StatelessWidget {
  const _TextCard({required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.gray50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.gray100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.gray900,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              height: 1.4,
              color: AppColors.gray600,
            ),
          ),
        ],
      ),
    );
  }
}

class _BulletedCard extends StatelessWidget {
  const _BulletedCard({required this.title, required this.items});

  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.gray50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.gray100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.gray900,
            ),
          ),
          const SizedBox(height: 8),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Icon(
                      Icons.circle,
                      size: 5,
                      color: AppColors.emerald600,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.35,
                        color: AppColors.gray600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MealCard extends StatelessWidget {
  const _MealCard({required this.place});

  final Place place;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.gray50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.gray100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'Ас мәзірі ұсынысы',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.gray900,
            ),
          ),
          const SizedBox(height: 8),
          _mealLine('Таңғы ас', place.breakfastSuggestions),
          const SizedBox(height: 4),
          _mealLine('Түскі ас', place.lunchSuggestions),
          const SizedBox(height: 4),
          _mealLine('Кешкі ас', place.dinnerSuggestions),
        ],
      ),
    );
  }

  Widget _mealLine(String label, List<String> items) {
    final text = items.isEmpty ? '-' : items.join(', ');
    return Text(
      '$label: $text',
      style: const TextStyle(
        fontSize: 13,
        height: 1.35,
        color: AppColors.gray600,
      ),
    );
  }
}

class _PlanningSummaryCard extends StatelessWidget {
  const _PlanningSummaryCard({required this.place});

  final Place place;

  @override
  Widget build(BuildContext context) {
    final budgetText = place.budget.isEmpty ? '-' : place.budget;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.emerald50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.emerald100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'Сапарға дайындық',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF065F46),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Киім үлгісі: ${place.clothingAdvice}',
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF047857),
              height: 1.35,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Бюджет: $budgetText',
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF047857),
              height: 1.35,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Ең жақсы маусым: ${place.bestSeason}',
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF047857),
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}
