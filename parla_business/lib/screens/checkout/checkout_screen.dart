import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/currency_utils.dart';
import '../../core/utils/dummy_data.dart';
import '../../providers/checkout_provider.dart';
import '../../providers/clients_provider.dart';
import '../../widgets/checkout/cart_item_card.dart';
import '../../widgets/checkout/cart_quick_actions_sheet.dart';
import '../../widgets/checkout/payment_method_sheet.dart';
import '../../widgets/checkout/service_selector_sheet.dart';
import '../../widgets/checkout/tip_selector_sheet.dart';
import '../../widgets/common/parla_button.dart';
import '../../widgets/common/parla_card.dart';
import '../../widgets/appointments/client_actions_sheet.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final checkout = Provider.of<CheckoutProvider>(context);
    final clients = Provider.of<ClientsProvider>(context);

    return ColoredBox(
      color: AppColors.background,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _clientSection(context, checkout, clients),
                  const SizedBox(height: 20),
                  if (checkout.cartItems.isEmpty)
                    _emptyCart(context, checkout)
                  else
                    _cartContent(context, checkout),
                ],
              ),
            ),
          ),
          if (checkout.cartItems.isNotEmpty) _bottomBar(context, checkout),
        ],
      ),
    );
  }

  Widget _clientSection(BuildContext context, CheckoutProvider checkout, ClientsProvider clients) {
    final client = checkout.selectedClient;
    if (client == null) {
      return InkWell(
        onTap: () => _pickClient(context, checkout, clients),
        child: ParlaCard(
          child: Row(
            children: [
              const Icon(LucideIcons.userPlus, color: AppColors.primary),
              const SizedBox(width: 12),
              Text(AppStrings.addClient, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      );
    }
    return ParlaCard(
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primarySoft,
            child: Text(client.name[0].toUpperCase(), style: const TextStyle(color: AppColors.primary)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(client.name, style: AppTextStyles.titleMedium),
                if (client.phone != null) Text(client.phone!, style: AppTextStyles.bodySmall),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () => showClientActionsSheet(context: context, clientId: client.id),
            child: const Text(AppStrings.actions),
          ),
        ],
      ),
    );
  }

  void _pickClient(BuildContext context, CheckoutProvider checkout, ClientsProvider clients) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      builder: (ctx) => ListView(
        shrinkWrap: true,
        children: clients.clients
            .map((c) => ListTile(
                  title: Text(c.name),
                  onTap: () {
                    checkout.setSelectedClient(c);
                    Navigator.pop(ctx);
                  },
                ))
            .toList(),
      ),
    );
  }

  Widget _emptyCart(BuildContext context, CheckoutProvider checkout) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Column(
          children: [
            Icon(LucideIcons.shoppingCart, size: 72, color: AppColors.primary.withOpacity(0.5)),
            const SizedBox(height: 16),
            Text(AppStrings.emptyCart, style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(AppStrings.emptyCartHint, textAlign: TextAlign.center, style: AppTextStyles.bodySmall),
            const SizedBox(height: 24),
            ParlaButton(
              text: AppStrings.addToCart,
              width: 220,
              onPressed: () => showServiceSelectorSheet(
                context: context,
                onSelect: checkout.addToCart,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cartContent(BuildContext context, CheckoutProvider checkout) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...checkout.cartItems.map((s) => CartItemCard(
              service: s,
              staffName: dummyStaff[0].name,
              onRemove: () => checkout.removeFromCart(s.id),
            )),
        TextButton(
          onPressed: () => showServiceSelectorSheet(context: context, onSelect: checkout.addToCart),
          child: const Text('+ Hyzmat goş'),
        ),
      ],
    );
  }

  Widget _bottomBar(BuildContext context, CheckoutProvider checkout) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.surface, boxShadow: AppColors.kShadowUpMd),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('${AppStrings.toPay} >', style: AppTextStyles.bodySmall),
                  Text(CurrencyUtils.formatManat(checkout.total), style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.w700)),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(LucideIcons.moreVertical),
              onPressed: () => showCartQuickActionsSheet(context),
            ),
            Expanded(
              child: ParlaButton(
                text: AppStrings.continuePayment,
                onPressed: () {
                  showTipSelectorSheet(
                    context: context,
                    subtotal: checkout.subtotal,
                    currentTotal: checkout.total,
                    onContinue: (tip) {
                      checkout.setTip(tip);
                      showPaymentMethodSheet(
                        context: context,
                        total: checkout.total,
                        onPay: (method) async {
                          await checkout.completeSale(method, dummyStaff[0].id);
                          final saleId = checkout.completedSales.last.id;
                          checkout.clearCart();
                          if (context.mounted) {
                            context.push('/checkout/complete?saleId=$saleId');
                          }
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
