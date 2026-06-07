import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../models/models.dart';
import '../../widgets/qr_ticket_widget.dart';
import '../../widgets/app_button.dart';
import '../../widgets/nav_widgets.dart';

class QrDetailScreen extends StatelessWidget {
  const QrDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ticket = ModalRoute.of(context)!.settings.arguments as TicketModel;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'QR Ticket',
        actions: [
          IconButton(icon: const Icon(Icons.share_rounded), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 120),
        child: QrTicketWidget(ticket: ticket),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
        color: Colors.white,
        child: Row(
          children: [
            Expanded(
              child: AppButton(
                label: 'Download PDF',
                onPressed: () {},
                variant: AppButtonVariant.outlined,
                prefixIcon: Icons.download_rounded,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppButton(
                label: 'Share Ticket',
                onPressed: () {},
                prefixIcon: Icons.share_rounded,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
