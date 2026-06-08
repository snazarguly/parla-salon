import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/color_utils.dart';
import '../../core/utils/currency_utils.dart';
import '../../core/utils/date_utils.dart';
import '../../core/utils/dummy_data.dart';
import '../../models/models.dart';
import '../common/parla_input.dart';

class ServiceSelectorSheet extends StatefulWidget {
  final void Function(Service) onSelect;

  const ServiceSelectorSheet({super.key, required this.onSelect});

  @override
  State<ServiceSelectorSheet> createState() => _ServiceSelectorSheetState();
}

class _ServiceSelectorSheetState extends State<ServiceSelectorSheet> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = _search.text.toLowerCase();
    final filtered = dummyServices.where((s) => s.name.toLowerCase().contains(q)).toList();
    final grouped = <String, List<Service>>{};
    for (final s in filtered) {
      grouped.putIfAbsent(s.categoryId ?? '0', () => []).add(s);
    }

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) => Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2))),
            Padding(
              padding: const EdgeInsets.all(16),
              child: ParlaInput(
                hintText: 'Hyzmat gözle...',
                controller: _search,
                onChanged: (_) => setState(() {}),
                prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
              ),
            ),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: grouped.entries.map((e) {
                  final cat = dummyCategories.firstWhere((c) => c.id == e.key, orElse: () => dummyCategories.first);
                  final color = ColorUtils.fromHex(cat.color);
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                            const SizedBox(width: 8),
                            Text('${cat.name} (${e.value.length})', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                      ...e.value.map((s) => ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Container(width: 3, height: 44, color: color),
                            title: Text(s.name),
                            subtitle: Text(ParlaDateUtils.formatDuration(s.durationMinutes)),
                            trailing: Text(CurrencyUtils.formatManat(s.price)),
                            onTap: () {
                              widget.onSelect(s);
                              context.pop();
                            },
                          )),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void showServiceSelectorSheet({required BuildContext context, required void Function(Service) onSelect}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => ServiceSelectorSheet(onSelect: onSelect),
  );
}
