import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../widgets/app_button.dart';
import '../../widgets/nav_widgets.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  double _rating = 0;
  String _selectedType = 'General';
  final _commentCtrl = TextEditingController();
  bool _submitted = false;

  final _types = ['General', 'Booking', 'App Issue', 'Suggestion', 'Compliment'];

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  void _submit() async {
    if (_rating == 0 || _commentCtrl.text.isEmpty) return;
    await Future.delayed(const Duration(milliseconds: 800));
    setState(() => _submitted = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Share Feedback'),
      body: _submitted ? _buildSuccess() : _buildForm(),
    );
  }

  Widget _buildSuccess() => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 100, height: 100,
          decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
          child: const Icon(Icons.thumb_up_rounded, color: Colors.white, size: 50),
        ),
        const SizedBox(height: 24),
        Text('Thank You! 🙏', style: AppTypography.textTheme.headlineLarge),
        const SizedBox(height: 8),
        Text('Your feedback helps us improve VISTA', style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.textLight)),
        const SizedBox(height: 32),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: AppButton(label: 'Back to Home', onPressed: () => Navigator.pop(context)),
        ),
      ],
    ),
  );

  Widget _buildForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Rating
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Text('How was your experience?', style: AppTypography.textTheme.headlineSmall?.copyWith(color: Colors.white)),
                const SizedBox(height: 4),
                Text('Rate the VISTA app', style: AppTypography.textTheme.bodySmall?.copyWith(color: Colors.white70)),
                const SizedBox(height: 20),
                RatingBar.builder(
                  initialRating: _rating,
                  minRating: 1,
                  direction: Axis.horizontal,
                  allowHalfRating: true,
                  itemCount: 5,
                  itemSize: 40,
                  glowColor: AppColors.warning.withOpacity(0.5),
                  itemBuilder: (_, __) => const Icon(Icons.star_rounded, color: AppColors.warning),
                  onRatingUpdate: (r) => setState(() => _rating = r),
                ),
                if (_rating > 0) ...[
                  const SizedBox(height: 12),
                  Text(
                    ['', 'Poor', 'Fair', 'Good', 'Great', 'Excellent!'][_rating.round()],
                    style: AppTypography.textTheme.headlineSmall?.copyWith(color: Colors.white, fontSize: 18),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Category
          Text('Feedback Type', style: AppTypography.textTheme.titleLarge),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8, runSpacing: 8,
            children: _types.map((t) {
              final sel = _selectedType == t;
              return GestureDetector(
                onTap: () => setState(() => _selectedType = t),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: sel ? AppColors.primary : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: sel ? AppColors.primary : AppColors.border),
                  ),
                  child: Text(t, style: AppTypography.textTheme.labelMedium?.copyWith(color: sel ? Colors.white : AppColors.textDark)),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          // Comment
          Text('Your Comments', style: AppTypography.textTheme.titleLarge),
          const SizedBox(height: 10),
          TextField(
            controller: _commentCtrl,
            maxLines: 5,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Tell us about your experience with the app or any suggestions...',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.border)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
            ),
          ),
          const SizedBox(height: 16),
          // Image upload UI (mock)
          GestureDetector(
            onTap: () {},
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border, style: BorderStyle.none),
                borderRadius: BorderRadius.circular(14),
                color: AppColors.background,
              ),
              child: Column(
                children: [
                  const Icon(Icons.add_photo_alternate_outlined, size: 36, color: AppColors.textLight),
                  const SizedBox(height: 8),
                  Text('Add Screenshot (Optional)', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.textLight)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 28),
          AppButton(
            label: 'Submit Feedback',
            onPressed: (_rating > 0 && _commentCtrl.text.trim().isNotEmpty) ? _submit : null,
            suffixIcon: Icons.send_rounded,
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
