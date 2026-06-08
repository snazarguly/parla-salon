import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class RepeatOptionsSheet extends StatefulWidget {
  final String? initial;
  final void Function(String)? onSelected;

  const RepeatOptionsSheet({super.key, this.initial, this.onSelected});

  @override
  State<RepeatOptionsSheet> createState() => _RepeatOptionsSheetState();
}

class _RepeatOptionsSheetState extends State<RepeatOptionsSheet> {
  late String _selected;

  static const _options = [
    AppStrings.notRecurring,
    'Her gün',
    'Her hepde',
    'Her aý',
    'Öz düzgün',
  ];

  @override
  void initState() {
    super.initState();
    _selected = widget.initial ?? AppStrings.notRecurring;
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
          Text('Gaýtalama', style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.w700)),
          ..._options.map((opt) => RadioListTile<String>(
                value: opt,
                groupValue: _selected,
                activeColor: AppColors.primary,
                title: Text(opt, style: AppTextStyles.titleMedium),
                onChanged: (v) {
                  if (v == null) return;
                  setState(() => _selected = v);
                  widget.onSelected?.call(v);
                  context.pop();
                },
              )),
        ],
      ),
    );
  }
}

void showRepeatOptionsSheet({required BuildContext context, String? initial, void Function(String)? onSelected}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => RepeatOptionsSheet(initial: initial, onSelected: onSelected),
  );
}
