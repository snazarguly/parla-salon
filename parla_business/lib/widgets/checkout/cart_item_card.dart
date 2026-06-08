import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/color_utils.dart';
import '../../core/utils/currency_utils.dart';
import '../../core/utils/date_utils.dart';
import '../../models/models.dart';

class CartItemCard extends StatelessWidget {
  final Service service;
  final String staffName;
  final VoidCallback? onRemove;

  const CartItemCard({
    super.key,
    required this.service,
    this.staffName = 'Süleýman',
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final barColor = service.category != null
        ? ColorUtils.fromHex(service.category!.color)
        : AppColors.primary;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(width: 3, height: 52, color: barColor),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(service.name, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w600)),
                  Text(
                    '${ParlaDateUtils.formatDuration(service.durationMinutes)} · $staffName',
                    style: AppTextStyles.bodySmall,
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(CurrencyUtils.formatManat(service.price), style: AppTextStyles.titleMedium),
                if (onRemove != null)
                  IconButton(
                    icon: const Icon(Icons.close, size: 18),
                    onPressed: onRemove,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
