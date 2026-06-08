import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/currency_utils.dart';
import '../../core/utils/date_utils.dart';
import '../../core/utils/dummy_data.dart';
import '../../models/models.dart';
import '../../providers/checkout_provider.dart';
import '../../providers/clients_provider.dart';
import '../../widgets/common/parla_button.dart';
import '../../widgets/common/parla_card.dart';

class SaleDetailScreen extends StatelessWidget {
  final String id;
  const SaleDetailScreen({super.key, required this.id});

  String _paymentLabel(PaymentMethod m) {
    switch (m) {
      case PaymentMethod.cash:
        return AppStrings.cash;
      case PaymentMethod.giftCard:
        return AppStrings.giftCard;
      case PaymentMethod.installments:
        return AppStrings.installments;
      case PaymentMethod.terminal:
        return AppStrings.cardTerminal;
      case PaymentMethod.selfPay:
        return AppStrings.selfPay;
      case PaymentMethod.other:
        return AppStrings.other;
    }
  }

  @override
  Widget build(BuildContext context) {
    final sale = Provider.of<CheckoutProvider>(context).getSaleById(id);
    if (sale == null) {
      return Scaffold(appBar: AppBar(), body: const Center(child: Text(AppStrings.notFound)));
    }

    final client = sale.clientId != null
        ? Provider.of<ClientsProvider>(context, listen: false).getById(sale.clientId!)
        : null;
    Appointment? appointment;
    if (sale.appointmentId != null) {
      for (final a in dummyAppointments) {
        if (a.id == sale.appointmentId) {
          appointment = a;
          break;
        }
      }
    }
    final serviceName = appointment?.service?.name ?? 'Hyzmat';

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.background,
        bottomNavigationBar: const Material(
          child: TabBar(
            tabs: [
              Tab(text: AppStrings.saleInfo),
              Tab(text: AppStrings.saleActivity),
            ],
          ),
        ),
        appBar: AppBar(
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(AppStrings.saleCompletedBadge, style: AppTextStyles.labelSmall.copyWith(color: AppColors.success)),
              ),
            ],
          ),
          actions: [
            ParlaButton(text: AppStrings.rebook, width: 120, height: 36, onPressed: () {}),
            IconButton(icon: const Icon(LucideIcons.moreVertical), onPressed: () {}),
          ],
        ),
        body: TabBarView(
          children: [
            ListView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              children: [
                if (client != null)
                  ParlaCard(
                    child: Row(
                      children: [
                        CircleAvatar(child: Text(client.name[0])),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(client.name, style: AppTextStyles.titleMedium),
                            if (client.phone != null) Text(client.phone!, style: AppTextStyles.bodySmall),
                          ],
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 12),
                ParlaCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Satyş #${sale.saleNumber ?? sale.id}', style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w700)),
                      Text(ParlaDateUtils.formatTurkmenDate(sale.createdAt), style: AppTextStyles.bodySmall),
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: Text(serviceName, style: AppTextStyles.titleMedium)),
                          Text(CurrencyUtils.formatManat(sale.subtotal), style: AppTextStyles.titleMedium),
                        ],
                      ),
                      if (appointment != null)
                        Text(
                          '${ParlaDateUtils.formatTime(appointment.startTime)} · ${ParlaDateUtils.formatDuration(appointment.service?.durationMinutes ?? 0)} · ${appointment.staff?.name ?? ''}',
                          style: AppTextStyles.bodySmall,
                        ),
                      const Divider(height: 24),
                      _row(AppStrings.subtotal, sale.subtotal),
                      _row(AppStrings.total, sale.total, bold: true),
                      if (sale.payments.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            'Töleg: ${_paymentLabel(sale.payments.first.method)}',
                            style: AppTextStyles.bodySmall,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            ListView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              children: [
                ParlaCard(
                  child: Row(
                    children: [
                      const CircleAvatar(child: Text('S')),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Satyş ${sale.saleNumber} döredildi · ${ParlaDateUtils.formatTime(sale.createdAt)} · ${dummyStaff[0].name}',
                          style: AppTextStyles.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                if (sale.payments.isNotEmpty)
                  ParlaCard(
                    child: Row(
                      children: [
                        const CircleAvatar(child: Text('S')),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            '${CurrencyUtils.formatManat(sale.payments.first.amount)} töleg alyndy · ${_paymentLabel(sale.payments.first.method)}',
                            style: AppTextStyles.bodyMedium,
                          ),
                        ),
                        OutlinedButton(onPressed: () {}, child: const Text(AppStrings.actions)),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, double v, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: bold ? AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700) : AppTextStyles.bodyMedium),
          Text(CurrencyUtils.formatManat(v), style: bold ? AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700) : AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}
