import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/color_utils.dart';
import '../../core/utils/currency_utils.dart';
import '../../core/utils/date_utils.dart';
import '../../core/utils/dummy_data.dart';
import '../../models/models.dart';
import '../../providers/appointments_provider.dart';
import '../../providers/clients_provider.dart';
import '../../widgets/common/parla_button.dart';
import '../../widgets/common/parla_input.dart';

class NewAppointmentScreen extends StatefulWidget {
  const NewAppointmentScreen({super.key});

  @override
  State<NewAppointmentScreen> createState() => _NewAppointmentScreenState();
}

class _NewAppointmentScreenState extends State<NewAppointmentScreen> {
  final PageController _pageController = PageController();
  int _step = 0;
  Client? _selectedClient;
  Service? _selectedService;
  DateTime _selectedDate = DateTime(2026, 5, 23);
  String? _selectedTime;
  final _searchClientCtrl = TextEditingController();
  final _searchServiceCtrl = TextEditingController();

  static const _timeSlots = ['09:00', '10:00', '11:00', '12:30', '13:00', '14:00', '15:00', '16:00'];

  @override
  void dispose() {
    _pageController.dispose();
    _searchClientCtrl.dispose();
    _searchServiceCtrl.dispose();
    super.dispose();
  }

  void _next() {
    if (_step < 3) {
      setState(() => _step++);
      _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      _submit();
    }
  }

  void _submit() {
    if (_selectedService == null || _selectedTime == null) return;
    final parts = _selectedTime!.split(':');
    final start = DateTime(_selectedDate.year, _selectedDate.month, _selectedDate.day, int.parse(parts[0]), int.parse(parts[1]));
    final end = start.add(Duration(minutes: _selectedService!.durationMinutes));
    final apt = Appointment(
      id: 'apt_${DateTime.now().millisecondsSinceEpoch}',
      clientId: _selectedClient?.id,
      staffId: dummyStaff[0].id,
      serviceId: _selectedService!.id,
      status: AppointmentStatus.booked,
      startTime: start,
      endTime: end,
      price: _selectedService!.price,
      refNumber: 'APT-${DateTime.now().millisecondsSinceEpoch.toRadixString(16).toUpperCase()}',
      client: _selectedClient,
      staff: dummyStaff[0],
      service: _selectedService,
    );
    Provider.of<AppointmentsProvider>(context, listen: false).addAppointment(apt);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('${AppStrings.newAppointment} (${_step + 1}/4)'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (_step > 0) {
              setState(() => _step--);
              _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
            } else {
              context.pop();
            }
          },
        ),
      ),
      body: Column(
        children: [
          LinearProgressIndicator(value: (_step + 1) / 4, color: AppColors.primary, backgroundColor: AppColors.border),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [_stepClient(), _stepService(), _stepDateTime(), _stepConfirm()],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: ParlaButton(
              text: _step == 3 ? AppStrings.addAppointment : 'Dowam et',
              onPressed: _canContinue() ? _next : null,
            ),
          ),
        ],
      ),
    );
  }

  bool _canContinue() {
    switch (_step) {
      case 0:
        return true;
      case 1:
        return _selectedService != null;
      case 2:
        return _selectedTime != null;
      case 3:
        return true;
      default:
        return false;
    }
  }

  Widget _stepClient() {
    final clientsProv = Provider.of<ClientsProvider>(context);
    final query = _searchClientCtrl.text;
    final list = clientsProv.searchClients(query);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      children: [
        ParlaInput(
          hintText: AppStrings.searchClient,
          controller: _searchClientCtrl,
          onChanged: (_) => setState(() {}),
          prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () => setState(() => _selectedClient = null),
          child: const Text(AppStrings.walkInHint),
        ),
        Text(AppStrings.recentClients, style: AppTextStyles.labelMedium.copyWith(color: AppColors.textSecondary)),
        const SizedBox(height: 8),
        ...list.map((c) => ListTile(
              selected: _selectedClient?.id == c.id,
              selectedTileColor: AppColors.primarySoft,
              leading: CircleAvatar(
                backgroundColor: AppColors.primarySoft,
                child: Text(c.name[0].toUpperCase(), style: TextStyle(color: AppColors.primary)),
              ),
              title: Text(c.name),
              subtitle: Text(c.phone ?? c.email ?? ''),
              onTap: () => setState(() => _selectedClient = c),
            )),
      ],
    );
  }

  Widget _stepService() {
    final query = _searchServiceCtrl.text.toLowerCase();
    final filtered = dummyServices.where((s) => s.name.toLowerCase().contains(query)).toList();
    final grouped = <String, List<Service>>{};
    for (final s in filtered) {
      final catId = s.categoryId ?? '0';
      grouped.putIfAbsent(catId, () => []).add(s);
    }

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      children: [
        ParlaInput(
          hintText: AppStrings.searchService,
          controller: _searchServiceCtrl,
          onChanged: (_) => setState(() {}),
          prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 16),
        ...grouped.entries.map((e) {
          final cat = dummyCategories.firstWhere((c) => c.id == e.key, orElse: () => dummyCategories.first);
          final color = ColorUtils.fromHex(cat.color);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                    const SizedBox(width: 8),
                    Text('${cat.name} (${e.value.length})', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
              ...e.value.map((s) {
                final selected = _selectedService?.id == s.id;
                return InkWell(
                  onTap: () => setState(() => _selectedService = s),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: selected ? AppColors.primarySoft : AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: selected ? AppColors.primary : AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Container(width: 3, height: 40, color: color),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s.name, style: AppTextStyles.titleMedium),
                              Text(ParlaDateUtils.formatDuration(s.durationMinutes), style: AppTextStyles.bodySmall),
                            ],
                          ),
                        ),
                        Text(CurrencyUtils.formatManat(s.price), style: AppTextStyles.titleMedium),
                      ],
                    ),
                  ),
                );
              }),
            ],
          );
        }),
      ],
    );
  }

  Widget _stepDateTime() {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      children: [
        TableCalendar(
          firstDay: DateTime(2025),
          lastDay: DateTime(2027),
          focusedDay: _selectedDate,
          selectedDayPredicate: (d) => isSameDay(d, _selectedDate),
          onDaySelected: (d, _) => setState(() => _selectedDate = d),
          calendarStyle: CalendarStyle(
            selectedDecoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            todayDecoration: BoxDecoration(color: AppColors.primarySoft, shape: BoxShape.circle),
          ),
          headerStyle: HeaderStyle(
            titleTextStyle: AppTextStyles.titleMedium,
            formatButtonVisible: false,
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _chip(AppStrings.today, () => setState(() => _selectedDate = DateTime.now())),
              _chip(AppStrings.week1, () => setState(() => _selectedDate = DateTime.now().add(const Duration(days: 7)))),
              _chip(AppStrings.week2, () => setState(() => _selectedDate = DateTime.now().add(const Duration(days: 14)))),
              _chip(AppStrings.week3, () => setState(() => _selectedDate = DateTime.now().add(const Duration(days: 21)))),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text('Elýeterli wagtlar', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _timeSlots.map((t) {
            final sel = _selectedTime == t;
            return ChoiceChip(
              label: Text(t),
              selected: sel,
              selectedColor: AppColors.primarySoft,
              onSelected: (_) => setState(() => _selectedTime = t),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _chip(String label, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ActionChip(label: Text(label), onPressed: onTap),
    );
  }

  Widget _stepConfirm() {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppStrings.confirmSummary, style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 16),
              Text('Müşderi: ${_selectedClient?.name ?? 'Walk-in'}'),
              Text('Hyzmat: ${_selectedService?.name ?? '—'}'),
              Text('Sene: ${ParlaDateUtils.formatTurkmenDate(_selectedDate)}'),
              Text('Wagt: ${_selectedTime ?? '—'}'),
              if (_selectedService != null)
                Text('Bahasy: ${CurrencyUtils.formatManat(_selectedService!.price)}'),
            ],
          ),
        ),
      ),
    );
  }
}
