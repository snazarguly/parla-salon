import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/currency_utils.dart';
import '../../models/client.dart';
import '../../providers/clients_provider.dart';

class ClientRow extends StatelessWidget {
  final Client client;
  final ClientStats stats;

  const ClientRow({super.key, required this.client, required this.stats});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CircleAvatar(
        backgroundColor: AppColors.primarySoft,
        child: Text(
          client.name.isNotEmpty ? client.name[0].toUpperCase() : '?',
          style: AppTextStyles.titleMedium.copyWith(color: AppColors.primary),
        ),
      ),
      title: Text(client.name, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w600)),
      subtitle: Text(client.phone ?? client.email ?? '', style: AppTextStyles.bodySmall),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text('${stats.appointmentCount} ýazgy', style: AppTextStyles.labelSmall),
          Text(CurrencyUtils.formatManat(stats.totalSpent), style: AppTextStyles.labelSmall.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
      onTap: () => context.push('/clients/${client.id}'),
    );
  }
}
