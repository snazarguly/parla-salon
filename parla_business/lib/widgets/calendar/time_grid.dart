import 'package:flutter/material.dart';
import 'dart:async';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/appointment_model.dart';
import 'time_grid_painter.dart';
import 'appointment_block.dart';

class TimeGrid extends StatefulWidget {
  final List<AppointmentModel> appointments;
  final DateTime selectedDate;

  const TimeGrid({
    super.key,
    required this.appointments,
    required this.selectedDate,
  });

  @override
  State<TimeGrid> createState() => _TimeGridState();
}

class _TimeGridState extends State<TimeGrid> with TickerProviderStateMixin {
  late ScrollController _verticalScrollController;
  late AnimationController _animationController;
  late Animation<double> _pulseAnimation;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _verticalScrollController = ScrollController();

    // Pulse animation for the current time indicator dot
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    // Live update timer for the current time line position
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      if (mounted) {
        setState(() {});
      }
    });

    // Auto-scroll to 09:00 AM on initial load.
    // Since the grid starts at 08:00 AM, 09:00 AM is exactly at index 1.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_verticalScrollController.hasClients) {
        _verticalScrollController.jumpTo(AppSpacing.hourRowHeight);
      }
    });
  }

  @override
  void dispose() {
    _verticalScrollController.dispose();
    _animationController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    // Since the grid starts at 08:00 AM, subtract 8 hours
    final double currentTimeY =
        ((now.hour - 8) + (now.minute / 60.0)) * AppSpacing.hourRowHeight;
    final bool isToday = _isSameDay(widget.selectedDate, now);

    return LayoutBuilder(
      builder: (context, constraints) {
        final double gridWidth =
            constraints.maxWidth - AppSpacing.timeColumnWidth;
        const double hourHeight = AppSpacing.hourRowHeight;
        const double totalGridHeight =
            12 * hourHeight; // 08:00 to 20:00 = 12 hours

        return SingleChildScrollView(
          controller: _verticalScrollController,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Left Column: Hour Labels ──
              Column(
                children: List.generate(13, (index) {
                  final int hour = 8 + index;
                  final bool showLabel = hour >= 9 && hour <= 19;
                  final timeLabel = '${hour.toString().padLeft(2, '0')}:00';

                  return Container(
                    width: AppSpacing.timeColumnWidth,
                    height: hourHeight,
                    alignment: Alignment.topLeft,
                    padding: const EdgeInsets.only(
                      left: AppSpacing.s,
                      top: AppSpacing.xs,
                    ),
                    child: showLabel
                        ? Text(timeLabel, style: AppTextStyles.timeLabel)
                        : const SizedBox(),
                  );
                }),
              ),

              // ── Right Column: Appointment Grid ──
              Expanded(
                child: Container(
                  height: totalGridHeight,
                  color: AppColors.surface,
                  child: AnimatedBuilder(
                    animation: _pulseAnimation,
                    builder: (context, child) {
                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Positioned.fill(
                            child: CustomPaint(
                              painter: TimeGridPainter(
                                isToday: isToday,
                                currentTimeY: currentTimeY,
                                pulseValue: _pulseAnimation.value,
                                isFirstColumn: true,
                              ),
                            ),
                          ),
                          ...widget.appointments.map((apt) {
                            final double startHourVal = apt.startTime.hour
                                .toDouble();
                            final double startMinVal = apt.startTime.minute
                                .toDouble();
                            final double durationMin = apt.endTime
                                .difference(apt.startTime)
                                .inMinutes
                                .toDouble();

                            final double topOffset =
                                ((startHourVal - 8) + (startMinVal / 60.0)) *
                                hourHeight;
                            final double height =
                                (durationMin / 60.0) * hourHeight;

                            double blockLeft;
                            double blockWidth;

                            if (apt.id == '2') {
                              final double halfWidth = gridWidth / 2;
                              blockLeft = AppSpacing.xs;
                              blockWidth = halfWidth - AppSpacing.s / 2;
                            } else if (apt.id == '3') {
                              final double halfWidth = gridWidth / 2;
                              blockLeft = halfWidth + AppSpacing.xs / 2;
                              blockWidth = halfWidth - AppSpacing.s / 2;
                            } else {
                              blockLeft = AppSpacing.xs;
                              blockWidth = gridWidth - AppSpacing.s;
                            }

                            return Positioned(
                              top: topOffset,
                              left: blockLeft,
                              width: blockWidth,
                              height: height,
                              child: AppointmentBlock(
                                appointment: apt,
                                width: blockWidth,
                                height: height,
                                onTap: () {},
                              ),
                            );
                          }).toList(),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
