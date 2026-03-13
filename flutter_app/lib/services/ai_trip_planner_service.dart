import 'dart:math' as math;

import '../models/place.dart';

class AiTripRequest {
  const AiTripRequest({
    required this.peopleCount,
    required this.days,
    required this.totalBudgetKzt,
    required this.style,
    required this.hasChildren,
    required this.transportPreference,
  });

  final int peopleCount;
  final int days;
  final int totalBudgetKzt;
  final TravelStyle style;
  final bool hasChildren;
  final String transportPreference;
}

class AiDayPlan {
  const AiDayPlan({
    required this.day,
    required this.places,
    required this.breakfast,
    required this.lunch,
    required this.dinner,
    required this.hotel,
    required this.transport,
    required this.activities,
    required this.timeSuggestion,
    required this.estimatedCostKzt,
  });

  final int day;
  final List<Place> places;
  final String breakfast;
  final String lunch;
  final String dinner;
  final String hotel;
  final String transport;
  final String activities;
  final String timeSuggestion;
  final int estimatedCostKzt;
}

class AiTripPlan {
  const AiTripPlan({
    required this.days,
    required this.totalCostKzt,
    required this.summary,
    required this.tip,
  });

  final List<AiDayPlan> days;
  final int totalCostKzt;
  final String summary;
  final String tip;
}

enum TravelStyle { budget, comfortable, family, historical, nature, premium }

extension TravelStyleX on TravelStyle {
  String get label {
    switch (this) {
      case TravelStyle.budget:
        return 'Үнемді';
      case TravelStyle.comfortable:
        return 'Жайлы';
      case TravelStyle.family:
        return 'Отбасылық';
      case TravelStyle.historical:
        return 'Тарихи';
      case TravelStyle.nature:
        return 'Табиғат';
      case TravelStyle.premium:
        return 'Премиум';
    }
  }
}

class AiTripPlannerService {
  const AiTripPlannerService._();

  static String formatKzt(int amount) {
    final raw = amount.toString();
    final chars = raw.split('').reversed.toList();
    final buffer = StringBuffer();
    for (var i = 0; i < chars.length; i++) {
      if (i > 0 && i % 3 == 0) {
        buffer.write(' ');
      }
      buffer.write(chars[i]);
    }
    return '${buffer.toString().split('').reversed.join()} ₸';
  }

  static AiTripPlan generate({
    required AiTripRequest request,
    required List<Place> places,
  }) {
    final people = math.max<int>(1, request.peopleCount);
    final days = request.days.clamp(1, 7).toInt();
    final budget = math.max<int>(5000, request.totalBudgetKzt);
    final rooms = (people / 2).ceil();

    final stylePlaces = _pickPlacesByStyle(request.style, places);
    final sourcePlaces = stylePlaces.isEmpty ? places : stylePlaces;

    final profile = _costProfile(request.style);

    final dayPlans = <AiDayPlan>[];
    var total = 0;

    for (var i = 0; i < days; i++) {
      final place = sourcePlaces[i % sourcePlaces.length];
      final secondPlace = sourcePlaces[(i + 1) % sourcePlaces.length];
      final usedPlaces = days >= 3
          ? <Place>[place]
          : <Place>[place, secondPlace];

      final breakfast = place.breakfastSuggestions.isNotEmpty
          ? place.breakfastSuggestions.first
          : 'Жеңіл таңғы ас';
      final lunch = place.lunchSuggestions.isNotEmpty
          ? place.lunchSuggestions.first
          : 'Қаладағы ұлттық ас мәзірі';
      final dinner = place.dinnerSuggestions.isNotEmpty
          ? place.dinnerSuggestions.first
          : 'Кешкі ас';

      final hotel = place.stayOptions.isNotEmpty
          ? place.stayOptions.first
          : 'Қала орталығындағы қонақүй';

      final transport = request.transportPreference == 'Автоматты таңдау'
          ? (place.transportOptions.isNotEmpty
                ? place.transportOptions.first
                : 'Такси')
          : request.transportPreference;

      final mealCost =
          (profile.breakfast + profile.lunch + profile.dinner) * people;
      final hotelCost = profile.hotel * rooms;
      final transportCost = profile.transport;
      final visitCost =
          profile.visit * math.max<int>(1, usedPlaces.length) * people;
      final baseDayCost = mealCost + hotelCost + transportCost + visitCost;

      final activities = usedPlaces
          .expand(
            (p) => p.activities.isNotEmpty
                ? <String>[p.activities.first]
                : <String>[],
          )
          .toSet()
          .join(', ');

      final timeSuggestion = usedPlaces.length > 1
          ? '09:00-12:30 ${usedPlaces.first.name}, 14:00-17:30 ${usedPlaces.last.name}'
          : '09:30-17:00 ${usedPlaces.first.name}';

      dayPlans.add(
        AiDayPlan(
          day: i + 1,
          places: usedPlaces,
          breakfast: breakfast,
          lunch: lunch,
          dinner: dinner,
          hotel: hotel,
          transport: transport,
          activities: activities.isEmpty ? 'Фото және серуен' : activities,
          timeSuggestion: timeSuggestion,
          estimatedCostKzt: baseDayCost,
        ),
      );

      total += baseDayCost;
    }

    if (total > budget) {
      final scale = budget / total;
      final adjusted = <AiDayPlan>[];
      var remaining = budget;

      for (var i = 0; i < dayPlans.length; i++) {
        final plan = dayPlans[i];
        final daysLeft = dayPlans.length - i;
        final scaled = math.max<int>(
          1,
          (plan.estimatedCostKzt * scale).round(),
        );
        final maxAllowed = math.max<int>(1, remaining - (daysLeft - 1));
        final newCost = math.min<int>(scaled, maxAllowed);
        remaining -= newCost;

        adjusted.add(
          AiDayPlan(
            day: plan.day,
            places: plan.places,
            breakfast: plan.breakfast,
            lunch: plan.lunch,
            dinner: plan.dinner,
            hotel: plan.hotel,
            transport: plan.transport,
            activities: plan.activities,
            timeSuggestion: plan.timeSuggestion,
            estimatedCostKzt: newCost,
          ),
        );
      }

      final fixedTotal = adjusted.fold<int>(
        0,
        (sum, day) => sum + day.estimatedCostKzt,
      );

      return AiTripPlan(
        days: adjusted,
        totalCostKzt: fixedTotal,
        summary:
            '$days күндік жоспар дайын. Жалпы шығын ${formatKzt(fixedTotal)} және сіз енгізген ${formatKzt(budget)} бюджеттен аспайды.',
        tip:
            'Шығынды азайту үшін бір аудан ішіндегі орындарды бір күнге топтап, таксиді алдын ала броньдаңыз.',
      );
    }

    return AiTripPlan(
      days: dayPlans,
      totalCostKzt: total,
      summary:
          '$days күндік жоспар дайын. Жалпы шығын ${formatKzt(total)}. Бюджеттен қалғаны: ${formatKzt(budget - total)}.',
      tip: request.hasChildren
          ? 'Балалармен сапарда түскі үзілісті ұзақтау етіп жоспарлаңыз және күннен қорғайтын құралдар алыңыз.'
          : 'Күн сайын таңертеңгі уақытта тарихи нысандарға бару ыңғайлы, адам саны аз болады.',
    );
  }

  static List<Place> _pickPlacesByStyle(TravelStyle style, List<Place> places) {
    switch (style) {
      case TravelStyle.historical:
        return places.where((p) => p.category == 'Тарихи орындар').toList();
      case TravelStyle.nature:
        return places
            .where((p) => p.category == 'Табиғат және саябақтар')
            .toList();
      case TravelStyle.family:
        return places
            .where(
              (p) =>
                  p.category == 'Отбасылық орындар' ||
                  p.category == 'Табиғат және саябақтар',
            )
            .toList();
      case TravelStyle.budget:
        final sorted = [...places]
          ..sort((a, b) => a.budget.compareTo(b.budget));
        return sorted;
      case TravelStyle.premium:
        final sorted = [...places]
          ..sort((a, b) => b.rating.compareTo(a.rating));
        return sorted;
      case TravelStyle.comfortable:
        return places;
    }
  }

  static _CostProfile _costProfile(TravelStyle style) {
    switch (style) {
      case TravelStyle.budget:
        return const _CostProfile(
          breakfast: 2200,
          lunch: 3800,
          dinner: 4200,
          hotel: 15000,
          transport: 6500,
          visit: 2000,
        );
      case TravelStyle.family:
        return const _CostProfile(
          breakfast: 2600,
          lunch: 4300,
          dinner: 4700,
          hotel: 22000,
          transport: 9000,
          visit: 2500,
        );
      case TravelStyle.historical:
        return const _CostProfile(
          breakfast: 2400,
          lunch: 4000,
          dinner: 4500,
          hotel: 19000,
          transport: 8000,
          visit: 2300,
        );
      case TravelStyle.nature:
        return const _CostProfile(
          breakfast: 2500,
          lunch: 4200,
          dinner: 4800,
          hotel: 21000,
          transport: 9500,
          visit: 2600,
        );
      case TravelStyle.premium:
        return const _CostProfile(
          breakfast: 4800,
          lunch: 8500,
          dinner: 9800,
          hotel: 48000,
          transport: 16000,
          visit: 6000,
        );
      case TravelStyle.comfortable:
        return const _CostProfile(
          breakfast: 3000,
          lunch: 5200,
          dinner: 6200,
          hotel: 28000,
          transport: 10500,
          visit: 3000,
        );
    }
  }
}

class _CostProfile {
  const _CostProfile({
    required this.breakfast,
    required this.lunch,
    required this.dinner,
    required this.hotel,
    required this.transport,
    required this.visit,
  });

  final int breakfast;
  final int lunch;
  final int dinner;
  final int hotel;
  final int transport;
  final int visit;
}
