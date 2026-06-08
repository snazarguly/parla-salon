import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/currency_utils.dart';
import '../common/parla_button.dart';

class TipSelectorSheet extends StatefulWidget {
  final double subtotal;
  final double currentTotal;
  final void Function(double tip) onContinue;

  const TipSelectorSheet({
    super.key,
    required this.subtotal,
    required this.currentTotal,
    required this.onContinue,
  });

  @override
  State<TipSelectorSheet> createState() => _TipSelectorSheetState();
}

class _TipSelectorSheetState extends State<TipSelectorSheet> {
  double _tip = 0;
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    final options = [
      (AppStrings.noTip, 0.0),
      ('10%', widget.subtotal * 0.10),
      ('18%', widget.subtotal * 0.18),
      ('25%', widget.subtotal * 0.25),
    ];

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
          Text(AppStrings.selectTip, style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text('Tölemeli: ${CurrencyUtils.formatManat(widget.currentTotal)}', style: AppTextStyles.bodySmall),
          Text('Süleýman üçin mukdar saý', style: AppTextStyles.bodySmall),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 2.2,
            children: [
              ...List.generate(4, (i) {
                final label = options[i].$1;
                final amount = options[i].$2;
                final sel = _selected == i;
                return InkWell(
                  onTap: () => setState(() {
                    _selected = i;
                    _tip = amount;
                  }),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: sel ? AppColors.primary : AppColors.border, width: sel ? 2 : 1),
                      color: sel ? AppColors.primarySoft : AppColors.surface,
                    ),
                    child: Text(
                      i == 0 ? label : '$label · ${CurrencyUtils.formatManat(amount)}',
                      style: AppTextStyles.labelMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              }),
              InkWell(
                onTap: () {},
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add, size: 18),
                      SizedBox(width: 4),
                      Text(AppStrings.customTip),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppStrings.total, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
              Text(CurrencyUtils.formatManat(widget.currentTotal + _tip), style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 12),
          ParlaButton(
            text: AppStrings.continuePayment,
            onPressed: () {
              widget.onContinue(_tip);
              context.pop();
            },
          ),
        ],
      ),
    );
  }
}

void showTipSelectorSheet({
  required BuildContext context,
  required double subtotal,
  required double currentTotal,
  required void Function(double tip) onContinue,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => TipSelectorSheet(subtotal: subtotal, currentTotal: currentTotal, onContinue: onContinue),
  );
}
