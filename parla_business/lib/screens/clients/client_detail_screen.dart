import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../models/client.dart';
import '../../providers/clients_provider.dart';
import '../../providers/appointments_provider.dart';
import '../../widgets/common/parla_card.dart';

class ClientDetailScreen extends StatelessWidget {
  final String id;
  const ClientDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final client = Provider.of<ClientsProvider>(context).getById(id);
    if (client == null) {
      return Scaffold(appBar: AppBar(), body: const Center(child: Text(AppStrings.notFound)));
    }

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: NestedScrollView(
          headerSliverBuilder: (context, _) => [
            SliverAppBar(
              expandedHeight: 160,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  color: AppColors.primarySoft,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      CircleAvatar(
                        radius: 36,
                        backgroundColor: AppColors.primary,
                        child: Text(
                          client.name[0].toUpperCase(),
                          style: AppTextStyles.headlineMedium.copyWith(color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(client.name, style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.w700)),
                      if (client.phone != null) Text(client.phone!, style: AppTextStyles.bodySmall),
                      if (client.email != null) Text(client.email!, style: AppTextStyles.bodySmall),
                    ],
                  ),
                ),
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: _TabBarDelegate(const TabBar(
                tabs: [
                  Tab(text: AppStrings.clientInfo),
                  Tab(text: AppStrings.clientAppointments),
                  Tab(text: AppStrings.clientSales),
                  Tab(text: AppStrings.clientMessages),
                ],
              )),
            ),
          ],
          body: TabBarView(
            children: [
              _infoTab(client),
              _appointmentsTab(context, id),
              const Center(child: Text('Satyşlar')),
              const Center(child: Text('Habarlaşma')),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoTab(Client client) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      children: [
        ParlaCard(child: Column(children: [
          _infoRow('At', client.name),
          if (client.phone != null) _infoRow('Telefon', client.phone!),
          if (client.email != null) _infoRow('Email', client.email!),
          _infoRow('Doglan güni', '—'),
        ])),
        const SizedBox(height: 16),
        Text(AppStrings.notes, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        ParlaCard(child: Text(client.notes ?? 'Bellik ýok', style: AppTextStyles.bodyMedium)),
        const SizedBox(height: 16),
        ParlaCard(
          border: Border.all(
            color: client.allergyNotes != null ? AppColors.warning : AppColors.border,
            width: client.allergyNotes != null ? 1.5 : 1,
          ),
          child: Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: AppColors.warning, size: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppStrings.allergy, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w600)),
                    Text(client.allergyNotes ?? 'Allergýa ýok', style: AppTextStyles.bodySmall),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          children: client.tags.map((t) => Chip(label: Text(t), backgroundColor: AppColors.primarySoft)).toList(),
        ),
      ],
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.bodySmall),
          Text(value, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _appointmentsTab(BuildContext context, String clientId) {
    final apts = Provider.of<AppointmentsProvider>(context)
        .appointments
        .where((a) => a.clientId == clientId || a.client?.id == clientId)
        .toList();
    if (apts.isEmpty) return const Center(child: Text('Ýazgy ýok'));
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: apts.length,
      itemBuilder: (_, i) {
        final a = apts[i];
        return ListTile(
          title: Text(a.service?.name ?? ''),
          subtitle: Text('${a.startTime.day}/${a.startTime.month} ${a.startTime.hour}:${a.startTime.minute.toString().padLeft(2, '0')}'),
        );
      },
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  const _TabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;
  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(color: AppColors.surface, child: tabBar);
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => false;
}
