import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/color_utils.dart';
import '../../core/utils/currency_utils.dart';
import '../../core/utils/date_utils.dart';
import '../../models/models.dart';
import '../../providers/appointments_provider.dart';
import '../../providers/checkout_provider.dart';
import '../../widgets/appointments/client_actions_sheet.dart';
import '../../widgets/appointments/quick_actions_sheet.dart';
import '../../widgets/appointments/status_badge.dart';
import '../../widgets/appointments/status_change_sheet.dart';
import '../../widgets/common/parla_button.dart';
import '../../widgets/common/parla_card.dart';

class AppointmentDetailScreen extends StatelessWidget {
  final String id;
  const AppointmentDetailScreen({super.key, required this.id});

  Color _statusColor(AppointmentStatus s) {
    switch (s) {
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
      case AppointmentStatus.cancelled:
        return AppColors.danger;
    }
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<AppointmentsProvider>(context);
    final apt = prov.getById(id);

    if (apt == null) {
      return Scaffold(
        appBar: AppBar(title: const Text(AppStrings.notFound)),
        body: Center(child: ParlaButton(text: AppStrings.retry, onPressed: () => context.pop(), width: 200)),
      );
    }

    final statusColor = _statusColor(apt.status);
    final tax = apt.price * 0.08;
    final total = apt.price + tax;
    final catColor = apt.service?.category != null
        ? ColorUtils.fromHex(apt.service!.category!.color)
        : AppColors.primary;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: statusColor,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.close), onPressed: () => context.pop()),
        title: GestureDetector(
          onTap: () => showStatusChangeSheet(
            context: context,
            currentStatus: apt.status,
            onStatusSelected: (s) => prov.updateAppointmentStatus(id, s),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                ParlaDateUtils.formatTurkmenDate(apt.startTime),
                style: AppTextStyles.titleMedium.copyWith(color: Colors.white),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 20),
            ],
          ),
        ),
        actions: [StatusBadge(status: apt.status)],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ParlaCard(
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: AppColors.primarySoft,
                          child: Text(
                            (apt.client?.name.isNotEmpty == true ? apt.client!.name[0] : '?').toUpperCase(),
                            style: AppTextStyles.headlineSmall.copyWith(color: AppColors.primary),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(apt.client?.name ?? 'Walk-in', style: AppTextStyles.titleLarge),
                              if (apt.client?.phone != null)
                                Text(apt.client!.phone!, style: AppTextStyles.bodySmall),
                            ],
                          ),
                        ),
                        OutlinedButton(
                          onPressed: () => showClientActionsSheet(context: context, clientId: apt.clientId),
                          child: const Text(AppStrings.actions),
                        ),
                        IconButton(
                          icon: const Icon(LucideIcons.phone, color: AppColors.primary),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  ParlaCard(
                    child: Column(
                      children: [
                        _rowIcon(LucideIcons.calendar, ParlaDateUtils.formatTurkmenDate(apt.startTime)),
                        const Divider(height: 20),
                        _rowIcon(
                          LucideIcons.clock,
                          '${ParlaDateUtils.formatTime(apt.startTime)} – ${ParlaDateUtils.formatTime(apt.endTime)}',
                        ),
                        const Divider(height: 20),
                        _rowIcon(LucideIcons.repeat, apt.recurringFrequency ?? AppStrings.notRecurring),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(AppStrings.services, style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  ParlaCard(
                    child: Row(
                      children: [
                        Container(width: 3, height: 48, color: catColor, margin: const EdgeInsets.only(right: 12)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(apt.service?.name ?? '', style: AppTextStyles.titleMedium),
                              Text(
                                '${apt.service?.durationMinutes ?? 0} min · ${apt.staff?.name ?? ''}',
                                style: AppTextStyles.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        Text(CurrencyUtils.formatManat(apt.price), style: AppTextStyles.titleMedium),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.warning.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.warning.withOpacity(0.4)),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.warning_amber_rounded, color: AppColors.warning, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(AppStrings.staffUnavailable, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary)),
                        ),
                      ],
                    ),
                  ),
                  TextButton(onPressed: () {}, child: const Text(AppStrings.addService)),
                  const SizedBox(height: 16),
                  ParlaCard(
                    child: Column(
                      children: [
                        _sumRow(AppStrings.subtotal, apt.price),
                        _sumRow(AppStrings.tax, tax),
                        const Divider(),
                        _sumRow(AppStrings.toPay, total, bold: true),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              boxShadow: AppColors.kShadowUpMd,
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(LucideIcons.moreVertical),
                    onPressed: () => showQuickActionsSheet(
                      context: context,
                      onNoShow: () => prov.updateAppointmentStatus(id, AppointmentStatus.noShow),
                      onCancel: () => prov.updateAppointmentStatus(id, AppointmentStatus.cancelled),
                    ),
                  ),
                  Expanded(
                    child: ParlaButton(
                      text: AppStrings.payNow,
                      type: ParlaButtonType.outlined,
                      onPressed: () {
                        final checkout = Provider.of<CheckoutProvider>(context, listen: false);
                        checkout.loadFromAppointment(apt);
                        context.push('/checkout');
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ParlaButton(
                      text: AppStrings.checkout,
                      onPressed: () {
                        final checkout = Provider.of<CheckoutProvider>(context, listen: false);
                        checkout.loadFromAppointment(apt);
                        context.push('/checkout');
                      },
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

  Widget _rowIcon(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.textSecondary),
        const SizedBox(width: 12),
        Expanded(child: Text(text, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary))),
      ],
    );
  }

  Widget _sumRow(String label, double value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: bold ? AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700) : AppTextStyles.bodyMedium),
          Text(
            CurrencyUtils.formatManat(value),
            style: bold ? AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700) : AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }
}
