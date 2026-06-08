import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../models/appointment_model.dart';

class AppointmentBlock extends StatelessWidget {
  final AppointmentModel appointment;
  final double width;
  final double height;
  final VoidCallback? onTap;

  const AppointmentBlock({
    super.key,
    required this.appointment,
    required this.width,
    required this.height,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Exact Fresha style appointment block:
    final Color bgColor = AppColors.aptBlockBg;
    final Color borderColor = AppColors.aptBlockBorder;

    final String timeStr = '${DateFormat('HH:mm').format(appointment.startTime)} - ${DateFormat('HH:mm').format(appointment.endTime)} ';
    final String clientName = appointment.clientName;
    final String serviceName = appointment.serviceName;

    final bool showDragHandle = height >= 52.0;

    return Container(
      width: width,
      height: height,
      margin: const EdgeInsets.only(left: 2, right: 4), // tiny gap from grid edge
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: borderColor,
          width: 1.0,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(6),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    // Line 1: RichText with Time Range and Client Name
                    SizedBox(
                      width: double.infinity,
                      child: RichText(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        text: TextSpan(
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: AppColors.textPrimary,
                          ),
                          children: [
                            TextSpan(
                              text: timeStr,
                              style: const TextStyle(fontWeight: FontWeight.normal),
                            ),
                            TextSpan(
                              text: clientName,
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    // Line 2: Service Name
                    if (height > 32.0)
                      Expanded(
                        child: Text(
                          serviceName,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.normal,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                ),
                // Bottom Center Drag Handle (only when height >= 52px)
                if (showDragHandle)
                  const Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Icon(
                        Icons.drag_handle,
                        size: 14,
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
