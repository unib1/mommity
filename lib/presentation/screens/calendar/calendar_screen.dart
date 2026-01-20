import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../../application/providers/auth_provider.dart';
import '../../../../application/providers/pregnancy_provider.dart';
import '../../../../config/theme/app_theme.dart';

const _quotes = [
  'You are doing an amazing job. Every week counts.',
  'Your body is creating life. Be gentle with yourself.',
  'Small steps every day. You’ve got this.',
  'Rest when you need to. It’s part of the work.',
  'Trust the journey. You and your baby are a team.',
  'Your strength is greater than you know.',
  'One step at a time. That’s enough.',
];

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  DateTime _focused = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final isGuest = ref.watch(authProvider).isGuest;
    final pregnancy = ref.watch(pregnancyProvider);
    final p = pregnancy ?? (isGuest ? samplePregnancy : null);

    if (p == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Pregnancy Calendar')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'Add your pregnancy details to see your calendar and EDD.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ),
      );
    }

    final quote = _quotes[DateTime.now().weekday % _quotes.length];
    final ancDates = <DateTime>{};
    if (p.nextAncBooking != null) ancDates.add(p.nextAncBooking!);
    if (p.lastAncCheckup != null) ancDates.add(p.lastAncCheckup!);
    final extra = p.nextAncBooking?.add(const Duration(days: 28));
    if (extra != null && extra.isAfter(DateTime.now()) && extra.isBefore(DateTime.now().add(const Duration(days: 90)))) {
      ancDates.add(extra);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Pregnancy Calendar')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: AppTheme.primaryBlue.withOpacity(0.08),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Gestational age',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppTheme.primaryBlue),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${p.currentWeek} weeks and ${p.currentDay} days',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Expected due date',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppTheme.primaryBlue),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('EEEE, MMMM d, y').format(p.expectedDeliveryDate),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.format_quote, color: AppTheme.accentPink.withOpacity(0.7), size: 36),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        quote,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontStyle: FontStyle.italic,
                              color: AppTheme.textSecondary,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text('Calendar', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            TableCalendar(
              firstDay: p.lastMenstrualPeriod,
              lastDay: p.expectedDeliveryDate.add(const Duration(days: 14)),
              focusedDay: _focused,
              calendarFormat: CalendarFormat.month,
              onDaySelected: (_, __) {},
              onPageChanged: (d) => setState(() => _focused = d),
              eventLoader: (day) {
                final d = DateTime(day.year, day.month, day.day);
                return ancDates.any((a) => a.year == d.year && a.month == d.month && a.day == d.day)
                    ? ['ANC']
                    : [];
              },
              calendarStyle: CalendarStyle(
                markerSize: 6,
                markersMaxCount: 1,
                todayDecoration: BoxDecoration(
                  color: AppTheme.primaryBlue.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                selectedDecoration: const BoxDecoration(
                  color: AppTheme.primaryBlue,
                  shape: BoxShape.circle,
                ),
                markerDecoration: const BoxDecoration(
                  color: AppTheme.accentPink,
                  shape: BoxShape.circle,
                ),
              ),
              headerStyle: const HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(width: 12, height: 12, decoration: const BoxDecoration(color: AppTheme.accentPink, shape: BoxShape.circle)),
                const SizedBox(width: 8),
                Text('ANC appointment', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
