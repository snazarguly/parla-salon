import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../providers/clients_provider.dart';
import '../../widgets/clients/client_row.dart';
import '../../widgets/clients/client_search.dart';
import '../../widgets/common/async_content.dart';
import '../../widgets/common/parla_button.dart';

void showClientsMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(title: const Text('Müşderileri saý'), onTap: () => Navigator.pop(ctx)),
          ListTile(title: const Text('Müşderileri import et'), onTap: () => Navigator.pop(ctx)),
          ListTile(title: const Text('Birleşdir'), onTap: () => Navigator.pop(ctx)),
          const Divider(),
          ListTile(title: const Text('Export: Excel'), onTap: () => Navigator.pop(ctx)),
          ListTile(title: const Text('Export: CSV'), onTap: () => Navigator.pop(ctx)),
        ],
      ),
    );
}

class ClientsScreen extends StatefulWidget {
  const ClientsScreen({super.key});

  @override
  State<ClientsScreen> createState() => _ClientsScreenState();
}

class _ClientsScreenState extends State<ClientsScreen> {
  final _search = TextEditingController();
  bool _showImportBanner = true;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<ClientsProvider>(context);
    final list = prov.searchClients(_search.text);

    return ColoredBox(
      color: AppColors.background,
      child: AsyncContent(
        isLoading: prov.isLoading,
        error: prov.error,
        onRetry: () {},
        child: Column(
          children: [
            if (_showImportBanner)
              Container(
                margin: const EdgeInsets.all(AppSpacing.screenPadding),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [AppColors.primary, AppColors.secondary]),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppStrings.importBanner, style: AppTextStyles.titleMedium.copyWith(color: Colors.white)),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ParlaButton(
                          text: AppStrings.startImport,
                          type: ParlaButtonType.outlined,
                          width: 140,
                          height: 40,
                          onPressed: () => setState(() => _showImportBanner = false),
                        ),
                        TextButton(
                          onPressed: () => setState(() => _showImportBanner = false),
                          child: Text(AppStrings.learnMore, style: TextStyle(color: Colors.white.withOpacity(0.9))),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
              child: ClientSearch(controller: _search, onChanged: (_) => setState(() {})),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, i) {
                  final c = list[i];
                  return ClientRow(client: c, stats: prov.getStatsForClient(c.id));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

