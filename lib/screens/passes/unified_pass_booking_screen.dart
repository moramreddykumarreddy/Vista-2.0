import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../config/app_routes.dart';

class UnifiedPassBookingScreen extends StatefulWidget {
  final String passTitle;
  const UnifiedPassBookingScreen({super.key, required this.passTitle});

  @override
  State<UnifiedPassBookingScreen> createState() => _UnifiedPassBookingScreenState();
}

class _UnifiedPassBookingScreenState extends State<UnifiedPassBookingScreen> {
  DateTime _selectedDate = DateTime.now();
  String? _selectedValidity;
  int _adults = 1;
  int _children = 0;

  static const _validityOptions = [
    _ValidityOption('1 Day',    1,   149),
    _ValidityOption('1 Month',  30,  499),
    _ValidityOption('3 Months', 90,  999),
    _ValidityOption('6 Months', 180, 1499),
    _ValidityOption('1 Year',   365, 1999),
  ];

  _ValidityOption? get _selectedOption =>
      _validityOptions.where((v) => v.label == _selectedValidity).firstOrNull;

  double get _total {
    if (_selectedOption == null) return 0;
    return (_adults + _children) * _selectedOption!.price.toDouble();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
          color: AppColors.textDark,
        ),
        title: Text(
          'Ticket Booking',
          style: AppTypography.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Pass title banner ──────────────────────────
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.07),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.primary.withOpacity(0.15)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 42, height: 42,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.confirmation_num_rounded, color: Colors.white, size: 22),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            widget.passTitle,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ── Date picker ────────────────────────────────
                  _SectionLabel(label: 'Date', required: true),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _selectedDate,
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 365)),
                        builder: (ctx, child) => Theme(
                          data: Theme.of(ctx).copyWith(
                            colorScheme: ColorScheme.light(primary: AppColors.accent),
                          ),
                          child: child!,
                        ),
                      );
                      if (picked != null) setState(() => _selectedDate = picked);
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.calendar_today_rounded, size: 18, color: AppColors.accent),
                          const SizedBox(width: 12),
                          Text(
                            DateFormat('d MMM yyyy').format(_selectedDate),
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1A1A2E),
                            ),
                          ),
                          const Spacer(),
                          Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey.shade500),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── Validity period ────────────────────────────
                  _SectionLabel(label: 'Select Validity Period', required: true),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      children: _validityOptions.map((opt) {
                        final isSelected = _selectedValidity == opt.label;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedValidity = opt.label),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.accent.withOpacity(0.06) : Colors.transparent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                // Radio circle
                                Container(
                                  width: 20, height: 20,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isSelected ? AppColors.accent : Colors.grey.shade400,
                                      width: 2,
                                    ),
                                  ),
                                  child: isSelected
                                      ? Center(
                                          child: Container(
                                            width: 10, height: 10,
                                            decoration: BoxDecoration(
                                              color: AppColors.accent,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                        )
                                      : null,
                                ),
                                const SizedBox(width: 14),
                                // Label
                                Expanded(
                                  child: Text(
                                    opt.label,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                      color: isSelected ? AppColors.accent : const Color(0xFF1A1A2E),
                                    ),
                                  ),
                                ),
                                // Price
                                Text(
                                  '₹${opt.price}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: isSelected ? AppColors.accent : Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── Visitors ───────────────────────────────────
                  _SectionLabel(label: 'Number of Visitors', required: true),
                  const SizedBox(height: 8),
                  _VisitorCounter(
                    label: 'Adults',
                    sublabel: '(Age 12+)',
                    count: _adults,
                    onIncrement: () => setState(() => _adults++),
                    onDecrement: () { if (_adults > 1) setState(() => _adults--); },
                  ),
                  const SizedBox(height: 10),
                  _VisitorCounter(
                    label: 'Children',
                    sublabel: '(Age 5–11)',
                    count: _children,
                    onIncrement: () => setState(() => _children++),
                    onDecrement: () { if (_children > 0) setState(() => _children--); },
                  ),

                  const SizedBox(height: 20),

                  // ── Summary card ───────────────────────────────
                  if (_selectedOption != null) ...[
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F9FA),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        children: [
                          _SummaryRow(label: 'Pass Type', value: _selectedValidity!),
                          _SummaryRow(label: 'Date', value: DateFormat('d MMM yyyy').format(_selectedDate)),
                          _SummaryRow(label: 'Visitors', value: '${_adults + _children} person(s)'),
                          _SummaryRow(label: 'Price/person', value: '₹${_selectedOption!.price}'),
                          const Divider(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Total Amount', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                              Text(
                                '₹${_total.toStringAsFixed(0)}',
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 18,
                                  color: AppColors.accent,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),

          // ── Bottom CTA ─────────────────────────────────────────
          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, -4)),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _selectedValidity == null
                    ? null
                    : () => Navigator.pushNamed(context, AppRoutes.bookingSuccess),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey.shade300,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
                child: Text(
                  _selectedValidity == null
                      ? 'Select a Validity Period'
                      : 'Proceed to Pay  ₹${_total.toStringAsFixed(0)}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Helper widgets ─────────────────────────────────────────────────────────

class _ValidityOption {
  final String label;
  final int days;
  final int price;
  const _ValidityOption(this.label, this.days, this.price);
}

class _SectionLabel extends StatelessWidget {
  final String label;
  final bool required;
  const _SectionLabel({required this.label, this.required = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E)),
        ),
        if (required) ...[
          const SizedBox(width: 4),
          const Text('*', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w700)),
        ],
      ],
    );
  }
}

class _VisitorCounter extends StatelessWidget {
  final String label;
  final String sublabel;
  final int count;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  const _VisitorCounter({
    required this.label,
    required this.sublabel,
    required this.count,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                Text(sublabel, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              ],
            ),
          ),
          // Decrement
          GestureDetector(
            onTap: onDecrement,
            child: Container(
              width: 34, height: 34,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.remove_rounded, size: 18),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text('$count', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          ),
          // Increment
          GestureDetector(
            onTap: onIncrement,
            child: Container(
              width: 34, height: 34,
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.add_rounded, color: Colors.white, size: 18),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    );
  }
}
