import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../data/places_data.dart';
import '../services/ai_trip_planner_service.dart';

class AiChatbotScreen extends StatefulWidget {
  const AiChatbotScreen({super.key});

  @override
  State<AiChatbotScreen> createState() => _AiChatbotScreenState();
}

class _AiChatbotScreenState extends State<AiChatbotScreen> {
  late final TextEditingController _peopleController;
  late final TextEditingController _daysController;
  late final TextEditingController _budgetController;

  TravelStyle _style = TravelStyle.comfortable;
  bool _hasChildren = false;
  String _transport = 'Автоматты таңдау';

  final List<_ChatMessage> _messages = <_ChatMessage>[
    const _ChatMessage(
      isUser: false,
      text:
          'Сәлем! Мен сапар жоспарлаушы AI көмекшімін. Төмендегі деректерді толтырыңыз, мен бюджетке сай толық маршрут құрамын.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _peopleController = TextEditingController(text: '2');
    _daysController = TextEditingController(text: '3');
    _budgetController = TextEditingController(text: '180000');
  }

  @override
  void dispose() {
    _peopleController.dispose();
    _daysController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  void _createPlan() {
    FocusScope.of(context).unfocus();

    final people = int.tryParse(_peopleController.text.trim()) ?? 2;
    final days = int.tryParse(_daysController.text.trim()) ?? 3;
    final budget = int.tryParse(_budgetController.text.trim()) ?? 120000;

    final request = AiTripRequest(
      peopleCount: people,
      days: days,
      totalBudgetKzt: budget,
      style: _style,
      hasChildren: _hasChildren,
      transportPreference: _transport,
    );

    final plan = AiTripPlannerService.generate(
      request: request,
      places: placesData,
    );

    final userText =
        'Сұраныс: $people адам, $days күн, бюджет ${AiTripPlannerService.formatKzt(budget)}, стиль: ${_style.label}, балалар: ${_hasChildren ? 'Иә' : 'Жоқ'}, транспорт: $_transport.';

    final planBuffer = StringBuffer();
    planBuffer.writeln(plan.summary);
    planBuffer.writeln('');
    for (final day in plan.days) {
      planBuffer.writeln('${day.day}-күн');
      planBuffer.writeln(
        'Баратын жер: ${day.places.map((p) => p.name).join(', ')}',
      );
      planBuffer.writeln('Уақыт: ${day.timeSuggestion}');
      planBuffer.writeln('Таңғы ас: ${day.breakfast}');
      planBuffer.writeln('Түскі ас: ${day.lunch}');
      planBuffer.writeln('Кешкі ас: ${day.dinner}');
      planBuffer.writeln('Қону: ${day.hotel}');
      planBuffer.writeln('Транспорт: ${day.transport}');
      planBuffer.writeln('Не істеуге болады: ${day.activities}');
      planBuffer.writeln(
        'Күндік шығын: ${AiTripPlannerService.formatKzt(day.estimatedCostKzt)}',
      );
      planBuffer.writeln('');
    }
    planBuffer.writeln(
      'Жалпы шығын: ${AiTripPlannerService.formatKzt(plan.totalCostKzt)}',
    );
    planBuffer.writeln('Кеңес: ${plan.tip}');

    setState(() {
      _messages.add(_ChatMessage(isUser: true, text: userText));
      _messages.add(
        _ChatMessage(isUser: false, text: planBuffer.toString().trim()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final transportOptions = <String>[
      'Автоматты таңдау',
      'Такси',
      'Жеке көлік',
      'Қоғамдық көлік',
      'Туристік автобус',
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
                    'AI чат-бот',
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
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  return Align(
                    alignment: message.isUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.sizeOf(context).width * 0.82,
                      ),
                      decoration: BoxDecoration(
                        color: message.isUser
                            ? AppColors.emerald600
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: message.isUser
                            ? null
                            : Border.all(color: AppColors.gray100),
                        boxShadow: const <BoxShadow>[
                          BoxShadow(
                            color: Color(0x14000000),
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        message.text,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.35,
                          color: message.isUser
                              ? AppColors.white
                              : AppColors.gray700,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              decoration: const BoxDecoration(
                color: AppColors.white,
                border: Border(top: BorderSide(color: AppColors.gray100)),
              ),
              child: Column(
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: _InlineInput(
                          label: 'Адам саны',
                          controller: _peopleController,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _InlineInput(
                          label: 'Күн саны',
                          controller: _daysController,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _InlineInput(
                    label: 'Жалпы бюджет (₸)',
                    controller: _budgetController,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: _DropdownField<TravelStyle>(
                          label: 'Сапар стилі',
                          value: _style,
                          items: TravelStyle.values
                              .map(
                                (style) => DropdownMenuItem<TravelStyle>(
                                  value: style,
                                  child: Text(style.label),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value == null) {
                              return;
                            }
                            setState(() => _style = value);
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _DropdownField<String>(
                          label: 'Транспорт',
                          value: _transport,
                          items: transportOptions
                              .map(
                                (value) => DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value == null) {
                              return;
                            }
                            setState(() => _transport = value);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: <Widget>[
                      Switch(
                        value: _hasChildren,
                        activeThumbColor: AppColors.emerald600,
                        activeTrackColor: AppColors.emerald200,
                        onChanged: (value) {
                          setState(() => _hasChildren = value);
                        },
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        'Балалармен сапар',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.gray600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            onPressed: _createPlan,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.emerald600,
                              foregroundColor: AppColors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: const Text(
                              'Жоспар құр',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InlineInput extends StatelessWidget {
  const _InlineInput({
    required this.label,
    required this.controller,
    this.keyboardType,
  });

  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: AppColors.gray50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gray100),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(
          fontSize: 13,
          color: AppColors.gray900,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 14,
          ),
          hintText: label,
          hintStyle: const TextStyle(
            fontSize: 12,
            color: AppColors.gray400,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _DropdownField<T> extends StatelessWidget {
  const _DropdownField({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.gray50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gray100),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isExpanded: true,
          hint: Text(label),
          icon: const Icon(Icons.keyboard_arrow_down, size: 18),
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.gray700,
            fontWeight: FontWeight.w600,
          ),
          onChanged: onChanged,
          items: items,
        ),
      ),
    );
  }
}

class _ChatMessage {
  const _ChatMessage({required this.isUser, required this.text});

  final bool isUser;
  final String text;
}
