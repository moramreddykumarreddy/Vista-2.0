import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../config/app_routes.dart';
import '../../data/dummy_data.dart';
import '../../models/models.dart';
import '../../widgets/app_button.dart';
import '../../widgets/nav_widgets.dart';

class BookingFlowScreen extends StatefulWidget {
  const BookingFlowScreen({super.key});

  @override
  State<BookingFlowScreen> createState() => _BookingFlowScreenState();
}

class _BookingFlowScreenState extends State<BookingFlowScreen> {
  int _step = 0;
  DateTime? _selectedDate;
  String? _selectedTime;
  int _adults = 1, _children = 0, _seniors = 0;
  String? _selectedPayment;

  final List<String> _timeSlots = [
    '06:00 AM – 09:00 AM',
    '09:00 AM – 12:00 PM',
    '12:00 PM – 03:00 PM',
    '03:00 PM – 06:00 PM',
    '06:00 PM – 09:00 PM',
  ];

  double _getTotal(AttractionModel a) {
    final prices = a.ticketPrices;
    return (_adults * (prices['adult'] ?? 0)) +
        (_children * (prices['child'] ?? 0)) +
        (_seniors * (prices['senior'] ?? 0));
  }

  @override
  Widget build(BuildContext context) {
    final attraction = ModalRoute.of(context)!.settings.arguments as AttractionModel;
    final isEvent = attraction.category == 'event';
    if (isEvent && _selectedDate == null) {
      final event = DummyData.events.firstWhere((e) => e.id == attraction.id);
      _selectedDate = event.startDate;
    }

    return Scaffold(
      appBar: CustomAppBar(title: 'Book Ticket – ${['Date', 'Time Slot', 'Visitors', 'Summary', 'Payment'][_step]}'),
      body: Column(
        children: [
          // Step indicator
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: List.generate(5, (i) {
                final done = _step > i;
                final active = _step == i;
                return Expanded(
                  child: Row(
                    children: [
                      Container(
                        width: 28, height: 28,
                        decoration: BoxDecoration(
                          color: done || active ? AppColors.primary : AppColors.border,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(done ? Icons.check_rounded : null, color: Colors.white, size: 14),
                      ),
                      if (i < 4) Expanded(
                        child: Container(
                          height: 3,
                          color: _step > i ? AppColors.primary : AppColors.border,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _buildStep(attraction),
            ),
          ),
          // Bottom nav
          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, -3))],
            ),
            child: Row(
              children: [
                if (_step > 0)
                  Expanded(
                    child: AppButton(
                      label: 'Back',
                      onPressed: () => setState(() => _step--),
                      variant: AppButtonVariant.outlined,
                    ),
                  ),
                if (_step > 0) const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: AppButton(
                    label: _step == 4 ? 'Confirm & Pay' : 'Continue',
                    onPressed: _canProceed() ? () {
                      if (_step == 4) {
                        Navigator.pushNamed(context, AppRoutes.bookingSuccess, arguments: attraction);
                      } else {
                        setState(() => _step++);
                      }
                    } : null,
                    suffixIcon: _step < 4 ? Icons.arrow_forward_rounded : null,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  bool _canProceed() {
    switch (_step) {
      case 0: return _selectedDate != null;
      case 1: return _selectedTime != null;
      case 2: return (_adults + _children + _seniors) > 0;
      case 3: return true;
      case 4: return _selectedPayment != null;
      default: return false;
    }
  }

  Widget _buildStep(AttractionModel a) {
    switch (_step) {
      case 0: return _dateStep(a);
      case 1: return _timeStep();
      case 2: return _visitorsStep(a);
      case 3: return _summaryStep(a);
      case 4: return _paymentStep(a);
      default: return const SizedBox();
    }
  }

  Widget _dateStep(AttractionModel a) {
    final isEvent = a.category == 'event';
    EventModel? event;
    if (isEvent) {
      event = DummyData.events.firstWhere((e) => e.id == a.id);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(isEvent ? 'Event Date' : 'Select Visit Date', style: AppTypography.textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text(
          isEvent 
              ? 'This event has fixed dates and the booking date has been automatically selected.' 
              : 'Choose a date for your visit', 
          style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.textLight),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10)],
          ),
          child: TableCalendar(
            firstDay: isEvent ? event!.startDate : DateTime.now(),
            lastDay: isEvent ? event!.endDate : DateTime.now().add(const Duration(days: 90)),
            focusedDay: _selectedDate ?? DateTime.now(),
            selectedDayPredicate: (d) => isSameDay(_selectedDate, d),
            onDaySelected: isEvent ? null : (s, f) => setState(() => _selectedDate = s),
            calendarStyle: CalendarStyle(
              selectedDecoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
              todayDecoration: BoxDecoration(
                border: Border.all(color: AppColors.primary, width: 2),
                shape: BoxShape.circle,
              ),
              todayTextStyle: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700),
            ),
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
              titleTextStyle: AppTypography.textTheme.titleMedium!,
            ),
          ),
        ),
        if (_selectedDate != null) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.event_rounded, color: AppColors.primary),
                const SizedBox(width: 10),
                Text(
                  isEvent && event!.startDate != event.endDate
                      ? '${DateFormat('EEEE, dd MMMM yyyy').format(event.startDate)} – ${DateFormat('dd MMMM yyyy').format(event.endDate)}'
                      : DateFormat('EEEE, dd MMMM yyyy').format(_selectedDate!),
                  style: AppTypography.textTheme.titleSmall?.copyWith(color: AppColors.primary),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _timeStep() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Select Time Slot', style: AppTypography.textTheme.headlineSmall),
      const SizedBox(height: 4),
      Text('Choose your preferred entry time', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.textLight)),
      const SizedBox(height: 20),
      ..._timeSlots.map((t) {
        final selected = _selectedTime == t;
        return GestureDetector(
          onTap: () => setState(() => _selectedTime = t),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: selected ? AppColors.primary : Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: selected ? AppColors.primary : AppColors.border, width: selected ? 2 : 1),
              boxShadow: selected ? [BoxShadow(color: AppColors.primary.withOpacity(0.25), blurRadius: 10)] : null,
            ),
            child: Row(
              children: [
                Icon(Icons.access_time_rounded, color: selected ? Colors.white : AppColors.textLight, size: 20),
                const SizedBox(width: 12),
                Text(t, style: AppTypography.textTheme.titleSmall?.copyWith(color: selected ? Colors.white : AppColors.textDark)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: selected ? Colors.white.withOpacity(0.2) : AppColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('Available', style: TextStyle(fontSize: 10, color: selected ? Colors.white : AppColors.success, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
        );
      }),
      const SizedBox(height: 20),
    ],
  );

  Widget _visitorsStep(AttractionModel a) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Select Visitors', style: AppTypography.textTheme.headlineSmall),
      const SizedBox(height: 4),
      Text('Add number of visitors by category', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.textLight)),
      const SizedBox(height: 20),
      Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10)]),
        child: Column(
          children: a.id == 'a021'
              ? [
                  _VisitorRow('Adult (Age above 12 years)', '₹${a.ticketPrices['adult']?.toStringAsFixed(0) ?? 0}', _adults, (v) => setState(() => _adults = v)),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _VisitorRow('Child (Age range: 4 to 12 years)', '₹${a.ticketPrices['child']?.toStringAsFixed(0) ?? 0}', _children, (v) => setState(() => _children = v)),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _VisitorRow('Infant (Age below 4 years)', '₹${a.ticketPrices['senior']?.toStringAsFixed(0) ?? 0}', _seniors, (v) => setState(() => _seniors = v)),
                ]
              : [
                  _VisitorRow('Adult (13+)', '₹${a.ticketPrices['adult']?.toStringAsFixed(0) ?? 0}', _adults, (v) => setState(() => _adults = v)),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _VisitorRow('Child (Below 12)', '₹${a.ticketPrices['child']?.toStringAsFixed(0) ?? 0}', _children, (v) => setState(() => _children = v)),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _VisitorRow('Senior (60+)', '₹${a.ticketPrices['senior']?.toStringAsFixed(0) ?? 0}', _seniors, (v) => setState(() => _seniors = v)),
                ],
        ),
      ),
      if ((_adults + _children + _seniors) > 0) ...[
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: AppColors.success.withOpacity(0.08), borderRadius: BorderRadius.circular(12)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${_adults + _children + _seniors} Visitors Total', style: AppTypography.textTheme.titleSmall?.copyWith(color: AppColors.success)),
              Text('₹${_getTotal(a).toStringAsFixed(0)}', style: AppTypography.textTheme.headlineSmall?.copyWith(color: AppColors.success)),
            ],
          ),
        ),
      ],
      const SizedBox(height: 20),
    ],
  );

  Widget _summaryStep(AttractionModel a) {
    final total = _getTotal(a);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Booking Summary', style: AppTypography.textTheme.headlineSmall),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(a.name, style: AppTypography.textTheme.headlineSmall?.copyWith(color: Colors.white)),
                    const SizedBox(height: 4),
                    Text(a.location, style: AppTypography.textTheme.bodySmall?.copyWith(color: Colors.white70)),
                    const SizedBox(height: 16),
                    _SummaryRow('Visit Date', DateFormat('dd MMM yyyy').format(_selectedDate!), Colors.white),
                    _SummaryRow('Time Slot', _selectedTime!, Colors.white),
                    _SummaryRow('Visitors', a.id == 'a021' ? '$_adults Adult · $_children Child · $_seniors Infant' : '$_adults Adult · $_children Child · $_seniors Senior', Colors.white),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
                ),
                child: Column(
                  children: [
                    _SummaryRow('Ticket Price', '₹${total.toStringAsFixed(0)}', Colors.white),
                    _SummaryRow('Convenience Fee', '₹0', Colors.white),
                    const Divider(color: Colors.white30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total Amount', style: AppTypography.textTheme.titleLarge?.copyWith(color: Colors.white)),
                        Text('₹${total.toStringAsFixed(0)}', style: AppTypography.textTheme.headlineMedium?.copyWith(color: Colors.white, fontSize: 24)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: AppColors.warningLight, borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              const Icon(Icons.info_outline_rounded, color: AppColors.warning, size: 18),
              const SizedBox(width: 10),
              Expanded(child: Text('Tickets are non-refundable after confirmation. Please verify all details before proceeding.', style: AppTypography.textTheme.bodySmall)),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _paymentStep(AttractionModel a) {
    final total = _getTotal(a);
    final methods = [
      ('upi', Icons.account_balance_wallet_rounded, 'UPI Payment', 'Google Pay, PhonePe, Paytm'),
      ('card', Icons.credit_card_rounded, 'Credit / Debit Card', 'Visa, Mastercard, RuPay'),
      ('wallet', Icons.wallet_rounded, 'Digital Wallet', 'Mobikwik, FreeCharge'),
      ('netbanking', Icons.account_balance_rounded, 'Net Banking', 'All major banks supported'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Select Payment Method', style: AppTypography.textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text('Choose how you\'d like to pay ₹${total.toStringAsFixed(0)}', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.textLight)),
        const SizedBox(height: 20),
        ...methods.map((m) {
          final selected = _selectedPayment == m.$1;
          return GestureDetector(
            onTap: () => setState(() => _selectedPayment = m.$1),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: selected ? AppColors.primary.withOpacity(0.06) : Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: selected ? AppColors.primary : AppColors.border, width: selected ? 2 : 1),
              ),
              child: Row(
                children: [
                  Container(
                    width: 42, height: 42,
                    decoration: BoxDecoration(
                      color: selected ? AppColors.primary : AppColors.background,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(m.$2, color: selected ? Colors.white : AppColors.textLight, size: 22),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(m.$3, style: AppTypography.textTheme.titleSmall?.copyWith(color: selected ? AppColors.primary : AppColors.textDark)),
                        Text(m.$4, style: AppTypography.textTheme.bodySmall),
                      ],
                    ),
                  ),
                  if (selected) const Icon(Icons.check_circle_rounded, color: AppColors.primary),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: AppColors.infoLight, borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              const Icon(Icons.lock_rounded, color: AppColors.info, size: 16),
              const SizedBox(width: 8),
              Text('256-bit SSL secured payment', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.info)),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _VisitorRow extends StatelessWidget {
  final String label;
  final String price;
  final int count;
  final Function(int) onChanged;
  const _VisitorRow(this.label, this.price, this.count, this.onChanged);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTypography.textTheme.titleSmall),
              Text(price, style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        Row(
          children: [
            GestureDetector(
              onTap: count > 0 ? () => onChanged(count - 1) : null,
              child: Container(
                width: 32, height: 32,
                decoration: BoxDecoration(
                  color: count > 0 ? AppColors.primary : AppColors.border,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.remove_rounded, color: Colors.white, size: 16),
              ),
            ),
            SizedBox(
              width: 36,
              child: Text(count.toString(), style: AppTypography.textTheme.headlineSmall?.copyWith(fontSize: 18), textAlign: TextAlign.center),
            ),
            GestureDetector(
              onTap: () => onChanged(count + 1),
              child: Container(
                width: 32, height: 32,
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.add_rounded, color: Colors.white, size: 16),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _SummaryRow(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: color.withOpacity(0.7), fontSize: 13)),
        Text(value, style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 13)),
      ],
    ),
  );
}
