import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/models.dart';

class StatusChangeSheet extends StatelessWidget {
  final AppointmentStatus currentStatus;
  final void Function(AppointmentStatus) onStatusSelected;

  const StatusChangeSheet({
    super.key,
    required this.currentStatus,
    required this.onStatusSelected,
  });

  Widget _buildOptionItem({
    required BuildContext context,
    required String label,
    required AppointmentStatus status,
    required Color color,
    required bool isSelected,
  }) {
    return ListTile(
      leading: Icon(
        isSelected ? Icons.check_circle : Icons.radio_button_off,
        color: color,
        size: 22,
      ),
      title: Text(
        label,
        style: AppTextStyles.titleMedium.copyWith(
          color: color,
          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      onTap: () {
        onStatusSelected(status);
        context.pop();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Ýazgy statusyny üýtget',
            style: AppTextStyles.headlineSmall.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          _buildOptionItem(
            context: context,
            label: 'Ýazylan (Booked)',
            status: AppointmentStatus.booked,
            color: AppColors.info,
            isSelected: currentStatus == AppointmentStatus.booked,
          ),
          _buildOptionItem(
            context: context,
            label: 'Tassyklanan (Confirmed)',
            status: AppointmentStatus.confirmed,
            color: AppColors.success,
            isSelected: currentStatus == AppointmentStatus.confirmed,
          ),
          _buildOptionItem(
            context: context,
            label: 'Müşderi geldi (Arrived)',
            status: AppointmentStatus.arrived,
            color: AppColors.teal,
            isSelected: currentStatus == AppointmentStatus.arrived,
          ),
          _buildOptionItem(
            context: context,
            label: 'Başlady (Started)',
            status: AppointmentStatus.started,
            color: AppColors.warning,
            isSelected: currentStatus == AppointmentStatus.started,
          ),
          _buildOptionItem(
            context: context,
            label: 'No-show (Gelmedi)',
            status: AppointmentStatus.noShow,
            color: AppColors.danger,
            isSelected: currentStatus == AppointmentStatus.noShow,
          ),
          _buildOptionItem(
            context: context,
            label: 'Ýatyr (Cancelled)',
            status: AppointmentStatus.cancelled,
            color: AppColors.danger,
            isSelected: currentStatus == AppointmentStatus.cancelled,
          ),
        ],
      ),
    );
  }
}

void showStatusChangeSheet({
  required BuildContext context,
  required AppointmentStatus currentStatus,
  required void Function(AppointmentStatus) onStatusSelected,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => StatusChangeSheet(
      currentStatus: currentStatus,
      onStatusSelected: onStatusSelected,
    ),
  );
}
