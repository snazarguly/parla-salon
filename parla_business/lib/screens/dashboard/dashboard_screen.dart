import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/date_utils.dart';
import '../../core/utils/currency_utils.dart';
import '../../providers/appointments_provider.dart';
import '../../providers/clients_provider.dart';
import '../../providers/checkout_provider.dart';
import '../../widgets/appointments/status_badge.dart';
import '../../models/models.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appointmentsProv = Provider.of<AppointmentsProvider>(context);
    final clientsProv = Provider.of<ClientsProvider>(context);
    final checkoutProv = Provider.of<CheckoutProvider>(context);

    // Get today's date matching mock data date (May 23, 2026)
    final today = DateTime(2026, 5, 23);
    final todaysAppointments = appointmentsProv.getAppointmentsForDate(today);

    // Calculate today's metrics
    final totalCompletedSales = checkoutProv.completedSales.where((s) {
      return s.createdAt.year == today.year &&
             s.createdAt.month == today.month &&
             s.createdAt.day == today.day;
    });
    final dailyTotal = totalCompletedSales.fold(0.0, (sum, s) => sum + s.total);
    final salesCount = totalCompletedSales.length;

    // Grid stats
    final apptsCount = todaysAppointments.length;
    final clientsCount = clientsProv.clients.length;
    const occupancyPercent = '84%';
    const waitlistCount = '3';

    return SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Wallet Card ──
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: AppColors.kShadowMd,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Şu günki satyş jemi',
                        style: AppTextStyles.labelMedium.copyWith(
                          color: Colors.white.withOpacity(0.85),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Icon(LucideIcons.wallet, color: Colors.white, size: 24),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    CurrencyUtils.formatManat(dailyTotal),
                    style: AppTextStyles.displayMedium.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Satyş sany: $salesCount',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: Colors.white.withOpacity(0.9),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Jemi tölegler',
                        style: AppTextStyles.labelSmall.copyWith(
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ── Stats Grid (2x2) ──
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.5,
              children: [
                _buildStatItem(
                  icon: LucideIcons.calendar,
                  label: 'Ýazgylar (Today)',
                  value: apptsCount.toString(),
                  color: AppColors.primary,
                ),
                _buildStatItem(
                  icon: LucideIcons.users,
                  label: 'Müşderi sany',
                  value: clientsCount.toString(),
                  color: AppColors.info,
                ),
                _buildStatItem(
                  icon: LucideIcons.percent,
                  label: 'Meşgullyk %',
                  value: occupancyPercent,
                  color: AppColors.success,
                ),
                _buildStatItem(
                  icon: LucideIcons.listOrdered,
                  label: 'Garaşma sanawy',
                  value: waitlistCount,
                  color: AppColors.warning,
                ),
              ],
            ),
            const SizedBox(height: 28),

            // ── Section Label ──
            Text(
              'Şu günki ýazgylar',
              style: AppTextStyles.headlineSmall.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),

            // ── Today's Appointments List ──
            if (todaysAppointments.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 32.0),
                child: Center(
                  child: Column(
                    children: [
                      const Icon(LucideIcons.calendarX, size: 48, color: AppColors.textTertiary),
                      const SizedBox(height: 12),
                      Text(
                        'Şu gün üçin ýazgy ýok',
                        style: AppTextStyles.bodyMedium,
                      ),
                    ],
                  ),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: todaysAppointments.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final apt = todaysAppointments[index];
                  return _buildAppointmentTile(context, apt);
                },
              ),
          ],
        ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 0.8),
        boxShadow: AppColors.kShadowSm,
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color, size: 20),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: AppTextStyles.titleLarge.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 22,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAppointmentTile(BuildContext context, Appointment apt) {
    final staffColor = Color(int.parse(apt.staff?.color.replaceAll('#', '0xff') ?? '0xff7c6cfa'));

    return GestureDetector(
      onTap: () => context.push('/appointments/${apt.id}'),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border, width: 0.8),
          boxShadow: AppColors.kShadowSm,
        ),
        child: Row(
          children: [
            // Left category visual border chip
            Container(
              width: 4,
              height: 72,
              decoration: BoxDecoration(
                color: staffColor,
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    // Time Layout
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ParlaDateUtils.formatTime(apt.startTime),
                          style: AppTextStyles.titleMedium.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          ParlaDateUtils.formatTime(apt.endTime),
                          style: AppTextStyles.labelSmall,
                        ),
                      ],
                    ),
                    const SizedBox(width: 20),
                    // Client & Service details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            apt.client?.name ?? 'Müşderi ýok',
                            style: AppTextStyles.titleSmall.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            apt.service?.name ?? 'Hyzmat saýlanmady',
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Status Badge
                    StatusBadge(status: apt.status),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
