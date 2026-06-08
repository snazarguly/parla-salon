import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/currency_utils.dart';
import '../../models/payment.dart';
import '../common/parla_button.dart';

class PaymentMethodSheet extends StatelessWidget {
  final double total;
  final void Function(PaymentMethod method) onPay;
  final VoidCallback? onSaveUnpaid;

  const PaymentMethodSheet({
    super.key,
    required this.total,
    required this.onPay,
    this.onSaveUnpaid,
  });

  Widget _methodTile(BuildContext context, {required IconData icon, required String label, required PaymentMethod method}) {
    return InkWell(
      onTap: () {
        onPay(method);
        context.pop();
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.primary, size: 28),
            const SizedBox(height: 8),
            Text(label, style: AppTextStyles.labelMedium, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppStrings.selectPayment, style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          Text(AppStrings.paymentMethods, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1.4,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _methodTile(context, icon: LucideIcons.banknote, label: AppStrings.cash, method: PaymentMethod.cash),
              _methodTile(context, icon: LucideIcons.gift, label: AppStrings.giftCard, method: PaymentMethod.giftCard),
              _methodTile(context, icon: LucideIcons.layoutGrid, label: AppStrings.installments, method: PaymentMethod.installments),
              _methodTile(context, icon: LucideIcons.dollarSign, label: AppStrings.other, method: PaymentMethod.other),
            ],
          ),
          const SizedBox(height: 16),
          Text(AppStrings.parlaPayments, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1.4,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _methodTile(context, icon: LucideIcons.creditCard, label: AppStrings.cardTerminal, method: PaymentMethod.terminal),
              _methodTile(context, icon: LucideIcons.smartphone, label: AppStrings.selfPay, method: PaymentMethod.selfPay),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppStrings.total, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
              Text(CurrencyUtils.formatManat(total), style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 12),
          ParlaButton(
            text: AppStrings.saveUnpaid,
            type: ParlaButtonType.outlined,
            onPressed: () {
              onSaveUnpaid?.call();
              context.pop();
            },
          ),
        ],
      ),
    );
  }
}

void showPaymentMethodSheet({
  required BuildContext context,
  required double total,
  required void Function(PaymentMethod method) onPay,
  VoidCallback? onSaveUnpaid,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => PaymentMethodSheet(total: total, onPay: onPay, onSaveUnpaid: onSaveUnpaid),
  );
}
