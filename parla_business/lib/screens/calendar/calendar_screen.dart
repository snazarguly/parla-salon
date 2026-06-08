import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/appointment_model.dart';
import '../../providers/calendar_provider.dart';
import '../../widgets/calendar/time_grid.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  // Local static mock appointments conforming to specifications
  static final _today = DateTime.now();
  final List<AppointmentModel> _mockAppointments = [
    AppointmentModel(
      id: '1',
      clientName: 'John Doe',
      serviceName: 'Стрижка',
      startTime: DateTime(_today.year, _today.month, _today.day, 11, 0),
      endTime: DateTime(_today.year, _today.month, _today.day, 11, 50),
      status: AppointmentStatusModel.booked,
      staffId: '1',
    ),
    AppointmentModel(
      id: '2',
      clientName: 'Parla',
      serviceName: 'Стрижка',
      startTime: DateTime(_today.year, _today.month, _today.day, 12, 30),
      endTime: DateTime(_today.year, _today.month, _today.day, 13, 20),
      status: AppointmentStatusModel.booked,
      staffId: '1',
    ),
    AppointmentModel(
      id: '3',
      clientName: 'Jane Doe',
      serviceName: 'Цвет волос',
      startTime: DateTime(_today.year, _today.month, _today.day, 13, 0),
      endTime: DateTime(_today.year, _today.month, _today.day, 13, 55),
      status: AppointmentStatusModel.confirmed,
      staffId: '1',
    ),
  ];

  @override
  void initState() {
    super.initState();
    // Initialize date selection state
    final calendarProv = Provider.of<CalendarProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      calendarProv.setSelectedDate(DateTime.now());
    });
  }

  Widget _buildNavItem(IconData icon, String label, bool selected) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          color: selected ? AppColors.primary : AppColors.textSecondary,
          size: 26.0,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTextStyles.labelSmall.copyWith(
            color: selected ? AppColors.primary : AppColors.textSecondary,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildCenterAction() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
        boxShadow: const [
          BoxShadow(
            color: Color(0x222E2028),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        icon: const Icon(Icons.add, color: AppColors.textLight, size: 28),
        onPressed: () => _showAddModal(),
      ),
    );
  }

  Future<void> _selectDate(
    BuildContext context,
    CalendarProvider provider,
  ) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.selectedDate,
      firstDate: DateTime(2025),
      lastDate: DateTime(2027),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: AppColors.textLight,
              onSurface: AppColors.textPrimary,
              surface: AppColors.surface,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: AppColors.primary),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      provider.setSelectedDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final calendarProv = Provider.of<CalendarProvider>(context);
    final selectedDate = calendarProv.selectedDate;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
        bottom: false,
        child: Column(
          children: [
            // --- TOP BANNER ---
            Container(
              height: 48.0,
              color: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.large),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.rocket_launch_outlined,
                        color: AppColors.textLight,
                      ),
                      const SizedBox(width: AppSpacing.s),
                      Text('Continue setup', style: AppTextStyles.bannerText),
                    ],
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 16.0,
                    color: AppColors.textLight,
                  ),
                ],
              ),
            ),

            // --- NAVIGATION BAR ---
            Container(
              height: 56.0,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.large),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppColors.divider)),
                color: AppColors.surface,
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.menu,
                      color: AppColors.textPrimary,
                      size: 24,
                    ),
                    onPressed: () => context.go('/menu'),
                  ),
                  const SizedBox(width: AppSpacing.large),
                  InkWell(
                    onTap: () => _selectDate(context, calendarProv),
                    child: Row(
                      children: [
                        Text(
                          DateFormat('E d MMM').format(selectedDate),
                          style: AppTextStyles.navTitle,
                        ),
                        const Icon(
                          Icons.arrow_drop_down,
                          color: AppColors.textPrimary,
                          size: 24,
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(
                      Icons.chat_bubble_outline,
                      color: AppColors.textPrimary,
                      size: 24,
                    ),
                    onPressed: () => context.go('/messages'),
                  ),
                  const SizedBox(width: AppSpacing.large),
                  Stack(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.notifications_none,
                          size: 24,
                          color: AppColors.textPrimary,
                        ),
                        onPressed: () => context.go('/notifications'),
                      ),
                      Positioned(
                        right: 6,
                        top: 8,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppColors.danger,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: AppSpacing.large),
                  GestureDetector(
                    onTap: () => context.go('/profile'),
                    child: CircleAvatar(
                      radius: 16.0,
                      backgroundColor: AppColors.avatarBg,
                      child: const Text(
                        'S',
                        style: TextStyle(
                          color: AppColors.textLight,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // --- STAFF SELECTOR AREA ---
            // --- STAFF SELECTOR AREA (chips) ---
            Container(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.s),
              alignment: Alignment.centerLeft,
              child: Consumer<CalendarProvider>(
                builder: (context, prov, _) {
                  final selected = prov.selectedStaffIds;
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.large,
                    ),
                    child: Row(
                      children: [
                        FilterChip(
                          label: const Text('All'),
                          selected: selected.contains('All'),
                          onSelected: (_) => prov.toggleStaffSelection('All'),
                        ),
                        const SizedBox(width: AppSpacing.s),
                        FilterChip(
                          label: const Text('Süleyman'),
                          selected: selected.contains('1'),
                          onSelected: (_) => prov.toggleStaffSelection('1'),
                        ),
                        const SizedBox(width: AppSpacing.s),
                        FilterChip(
                          label: const Text('Aýgül'),
                          selected: selected.contains('2'),
                          onSelected: (_) => prov.toggleStaffSelection('2'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const Divider(height: 1, color: AppColors.divider, thickness: 0.8),

            // --- CALENDAR GRID VIEW ---
            Expanded(
              child: TimeGrid(
                appointments: _mockAppointments,
                selectedDate: selectedDate,
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        height: 78.0,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.large),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.divider)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () => context.go('/calendar'),
              child: _buildNavItem(Icons.calendar_today, 'Kalendar', true),
            ),
            InkWell(
              onTap: () => context.go('/sales'),
              child: _buildNavItem(Icons.local_offer_outlined, 'Promos', false),
            ),
            _buildCenterAction(),
            InkWell(
              onTap: () => context.go('/customers'),
              child: _buildNavItem(
                Icons.sentiment_satisfied_outlined,
                'Smile',
                false,
              ),
            ),
            InkWell(
              onTap: () => context.go('/menu'),
              child: _buildNavItem(Icons.grid_view, 'Dashboard', false),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddModal() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.event_available),
                title: const Text('Ýazgy goş'),
                onTap: () {
                  Navigator.of(context).pop();
                  context.go('/add/appointment');
                },
              ),
              ListTile(
                leading: const Icon(Icons.group_add),
                title: const Text('Topar ýazgysy'),
                onTap: () {
                  Navigator.of(context).pop();
                  context.go('/add/group');
                },
              ),
              ListTile(
                leading: const Icon(Icons.block),
                title: const Text('Blokirlenen wagt'),
                onTap: () {
                  Navigator.of(context).pop();
                  context.go('/add/blocked');
                },
              ),
              ListTile(
                leading: const Icon(Icons.point_of_sale),
                title: const Text('Satyş'),
                onTap: () {
                  Navigator.of(context).pop();
                  context.go('/add/sale');
                },
              ),
              ListTile(
                leading: const Icon(Icons.payment),
                title: const Text('Çalt töleg'),
                onTap: () {
                  Navigator.of(context).pop();
                  context.go('/add/quick_payment');
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
