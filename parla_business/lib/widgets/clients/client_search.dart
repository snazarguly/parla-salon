import 'package:flutter/material.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../common/parla_input.dart';

class ClientSearch extends StatelessWidget {
  final TextEditingController controller;
  final void Function(String)? onChanged;

  const ClientSearch({super.key, required this.controller, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return ParlaInput(
      hintText: AppStrings.searchClients,
      controller: controller,
      onChanged: onChanged,
      prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
    );
  }
}
