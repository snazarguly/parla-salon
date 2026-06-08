import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class ClientActionsSheet extends StatelessWidget {
  final String? clientId;

  const ClientActionsSheet({super.key, this.clientId});

  Widget _item(BuildContext context, {required IconData icon, required String label, VoidCallback? onTap, Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? AppColors.textPrimary, size: 22),
      title: Text(label, style: AppTextStyles.titleMedium.copyWith(color: color ?? AppColors.textPrimary)),
      onTap: onTap ?? () => context.pop(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 16),
          Text('Müşderi hereketleri', style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.w700)),
          _item(context, icon: LucideIcons.user, label: 'Müşderini gör', onTap: () {
            context.pop();
            if (clientId != null) context.push('/clients/$clientId');
          }),
          _item(context, icon: LucideIcons.userMinus, label: 'Aýyr', onTap: () => context.pop()),
          _item(context, icon: LucideIcons.messageCircle, label: 'Habarlaş', onTap: () => context.pop()),
          _item(context, icon: LucideIcons.bell, label: 'Işgär duýduryşy', onTap: () => context.pop()),
          _item(context, icon: LucideIcons.alertTriangle, label: 'Allergý', onTap: () => context.pop()),
          _item(context, icon: LucideIcons.testTube, label: 'Patch test', onTap: () => context.pop()),
          _item(context, icon: LucideIcons.tag, label: 'Tag', onTap: () => context.pop()),
          _item(context, icon: LucideIcons.edit, label: 'Redaktirlä', onTap: () => context.pop()),
          _item(context, icon: LucideIcons.send, label: 'SMS iber', onTap: () => context.pop()),
          _item(context, icon: LucideIcons.ban, label: 'Blokla', onTap: () => context.pop()),
          _item(context, icon: LucideIcons.trash2, label: 'Poz', color: AppColors.danger, onTap: () => context.pop()),
        ],
      ),
    );
  }
}

void showClientActionsSheet({required BuildContext context, String? clientId}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => ClientActionsSheet(clientId: clientId),
  );
}
