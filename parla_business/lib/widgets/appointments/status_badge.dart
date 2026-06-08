import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/models.dart';

class StatusBadge extends StatelessWidget {
  final AppointmentStatus status;
  const StatusBadge({super.key, required this.status});

  String _getTurkmenText() {
    switch (status) {
      case AppointmentStatus.booked:
        return 'Ýazylan';
      case AppointmentStatus.confirmed:
        return 'Tassyklanan';
      case AppointmentStatus.arrived:
        return 'Geldi';
      case AppointmentStatus.started:
        return 'Başlady';
      case AppointmentStatus.completed:
        return 'Tamam';
      case AppointmentStatus.noShow:
        return 'Gelmedi';
      case AppointmentStatus.cancelled:
        return 'Ýatyryldy';
    }
  }

  Color _getBgColor() {
    switch (status) {
      case AppointmentStatus.booked:
        return AppColors.statusBooked;
      case AppointmentStatus.confirmed:
        return AppColors.statusConfirmed;
      case AppointmentStatus.arrived:
        return AppColors.statusArrived;
      case AppointmentStatus.started:
        return AppColors.statusStarted;
      case AppointmentStatus.completed:
        return AppColors.statusCompleted;
      case AppointmentStatus.noShow:
        return AppColors.statusNoShow;
      case AppointmentStatus.cancelled:
        return AppColors.statusCancelled;
    }
  }

  Color _getFgColor() {
    switch (status) {
      case AppointmentStatus.booked:
        return AppColors.info;
      case AppointmentStatus.confirmed:
        return AppColors.success;
      case AppointmentStatus.arrived:
        return AppColors.teal;
      case AppointmentStatus.started:
        return AppColors.warning;
      case AppointmentStatus.completed:
        return AppColors.success;
      case AppointmentStatus.noShow:
        return AppColors.danger;
      case AppointmentStatus.cancelled:
        return AppColors.danger;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bg = _getBgColor();
    final fg = _getFgColor();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: status == AppointmentStatus.completed ? fg : bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _getTurkmenText(),
        style: AppTextStyles.labelSmall.copyWith(
          color: status == AppointmentStatus.completed ? Colors.white : fg,
          fontWeight: FontWeight.w700,
          fontSize: 11,
        ),
      ),
    );
  }
}
