import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/currency_utils.dart';
import '../../core/utils/date_utils.dart';
import '../../core/utils/dummy_data.dart';
import '../../widgets/common/parla_bottom_sheet.dart';

class DailySalesScreen extends StatefulWidget {
  const DailySalesScreen({super.key});

  @override
  State<DailySalesScreen> createState() => _DailySalesScreenState();
}

class _DailySalesScreenState extends State<DailySalesScreen> {
  DateTime _date = DateTime(2026, 5, 23);

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2025),
      lastDate: DateTime(2027),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _export() {
    showParlaBottomSheet(
      context: context,
      title: 'Export',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(title: const Text(AppStrings.exportPdf), onTap: () => Navigator.pop(context)),
          ListTile(title: const Text(AppStrings.exportCsv), onTap: () => Navigator.pop(context)),
          ListTile(title: const Text(AppStrings.exportExcel), onTap: () => Navigator.pop(context)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = dummySales.fold(0.0, (s, sale) => s + sale.total);

    return ColoredBox(
      color: AppColors.background,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              icon: const Icon(LucideIcons.upload, color: AppColors.primary),
              onPressed: _export,
              tooltip: 'Export',
            ),
          ),
          OutlinedButton.icon(
            onPressed: _pickDate,
            icon: const Icon(Icons.calendar_today, size: 18),
            label: Text(ParlaDateUtils.formatTurkmenDate(_date)),
          ),
          const SizedBox(height: 16),
          Text('Satyş jemi: ${CurrencyUtils.formatManat(total)}', style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          Text('Satyşlar', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
          DataTable(
            columns: const [
              DataColumn(label: Text('#')),
              DataColumn(label: Text('Müşderi')),
              DataColumn(label: Text('Jemi')),
            ],
            rows: dummySales.map((s) {
              return DataRow(cells: [
                DataCell(Text('${s.saleNumber}')),
                DataCell(Text(s.clientId ?? '—')),
                DataCell(Text(CurrencyUtils.formatManat(s.total))),
              ]);
            }).toList(),
          ),
          const SizedBox(height: 24),
          Text('Kassa hereketi', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
          DataTable(
            columns: const [
              DataColumn(label: Text('Usul')),
              DataColumn(label: Text('Mukdar')),
            ],
            rows: [
              DataRow(cells: [
                const DataCell(Text(AppStrings.cash)),
                DataCell(Text(CurrencyUtils.formatManat(total))),
              ]),
            ],
          ),
        ],
      ),
    );
  }
}
