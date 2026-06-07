import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:intl/intl.dart';
import '../config/app_colors.dart';
import '../config/app_typography.dart';
import '../models/models.dart';

class QrTicketWidget extends StatelessWidget {
  final TicketModel ticket;

  const QrTicketWidget({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header strip
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              children: [
                Text(
                  'VISTA – VMRDA',
                  style: AppTypography.textTheme.titleMedium?.copyWith(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 12,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  ticket.attractionName,
                  style: AppTypography.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          // Ticket info rows
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _infoRow('Date', DateFormat('EEEE, dd MMM yyyy').format(ticket.visitDate)),
                const SizedBox(height: 12),
                _infoRow('Time Slot', ticket.timeSlot),
                const SizedBox(height: 12),
                _infoRow(
                  'Visitors',
                  '${ticket.adultCount} Adult  •  ${ticket.childCount} Child  •  ${ticket.seniorCount} Senior',
                ),
                const SizedBox(height: 12),
                _infoRow('Booking ID', ticket.bookingId),
              ],
            ),
          ),

          // Dashed divider
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: const BoxDecoration(
                    color: AppColors.background,
                    shape: BoxShape.circle,
                  ),
                ),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      const dashWidth = 8.0;
                      const dashSpace = 4.0;
                      final count = (constraints.maxWidth / (dashWidth + dashSpace)).floor();
                      return Row(
                        children: List.generate(
                          count,
                          (i) => Container(
                            width: dashWidth,
                            height: 1.5,
                            margin: const EdgeInsets.only(right: dashSpace),
                            color: AppColors.border,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  width: 20,
                  height: 20,
                  decoration: const BoxDecoration(
                    color: AppColors.background,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),

          // QR Code
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: QrImageView(
                    data: ticket.qrData,
                    version: QrVersions.auto,
                    size: 180,
                    eyeStyle: const QrEyeStyle(
                      eyeShape: QrEyeShape.square,
                      color: AppColors.primary,
                    ),
                    dataModuleStyle: const QrDataModuleStyle(
                      dataModuleShape: QrDataModuleShape.square,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Scan this QR code at the entrance',
                  style: AppTypography.textTheme.bodySmall?.copyWith(
                    color: AppColors.textLight,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  ticket.qrData,
                  style: AppTypography.textTheme.labelSmall?.copyWith(
                    color: AppColors.textMuted,
                    letterSpacing: 1,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          // Total amount footer
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: const BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Amount Paid',
                  style: AppTypography.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textLight,
                  ),
                ),
                Text(
                  '₹${ticket.totalAmount.toStringAsFixed(0)}',
                  style: AppTypography.textTheme.headlineSmall?.copyWith(
                    color: AppColors.primary,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.textLight),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            style: AppTypography.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
