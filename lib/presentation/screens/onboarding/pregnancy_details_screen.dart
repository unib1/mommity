import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../application/providers/pregnancy_provider.dart';
import '../../../../application/providers/profile_provider.dart';
import '../../../../config/routes/app_router.dart';

class PregnancyDetailsScreen extends ConsumerStatefulWidget {
  const PregnancyDetailsScreen({super.key});

  @override
  ConsumerState<PregnancyDetailsScreen> createState() =>
      _PregnancyDetailsScreenState();
}

class _PregnancyDetailsScreenState extends ConsumerState<PregnancyDetailsScreen> {
  final _numPregnancies = TextEditingController(text: '1');
  final _termDeliveries = TextEditingController(text: '0');
  final _pretermDeliveries = TextEditingController(text: '0');
  final _miscarriages = TextEditingController(text: '0');
  final _stillBirths = TextEditingController(text: '0');
  final _childrenLiving = TextEditingController(text: '0');
  DateTime? _lmp;
  bool _ancStarted = false;
  DateTime? _lastAncCheckup;
  DateTime? _nextAncBooking;

  @override
  void initState() {
    super.initState();
    final p = ref.read(pregnancyProvider);
    if (p != null) {
      _numPregnancies.text = '${p.numberOfPregnancies}';
      _termDeliveries.text = '${p.termDeliveries}';
      _pretermDeliveries.text = '${p.pretermDeliveries}';
      _miscarriages.text = '${p.miscarriages}';
      _stillBirths.text = '${p.stillBirths}';
      _childrenLiving.text = '${p.childrenLiving}';
      _lmp = p.lastMenstrualPeriod;
      _ancStarted = p.ancStarted;
      _lastAncCheckup = p.lastAncCheckup;
      _nextAncBooking = p.nextAncBooking;
    }
  }

  @override
  void dispose() {
    _numPregnancies.dispose();
    _termDeliveries.dispose();
    _pretermDeliveries.dispose();
    _miscarriages.dispose();
    _stillBirths.dispose();
    _childrenLiving.dispose();
    super.dispose();
  }

  int _int(TextEditingController c, int def) {
    final v = int.tryParse(c.text.trim());
    return v ?? def;
  }

  Future<void> _pickLmp() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _lmp ?? DateTime.now().subtract(const Duration(days: 24 * 7)),
      firstDate: DateTime.now().subtract(const Duration(days: 280)),
      lastDate: DateTime.now(),
    );
    if (d != null) setState(() => _lmp = d);
  }

  Future<void> _pickLastAnc() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _lastAncCheckup ?? DateTime.now(),
      firstDate: _lmp ?? DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (d != null) setState(() => _lastAncCheckup = d);
  }

  Future<void> _pickNextAnc() async {
    final initial = _nextAncBooking ??
        DateTime.now().add(const Duration(days: 7));
    final d = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (d != null) setState(() => _nextAncBooking = d);
  }

  void _onNext() async {
    if (_lmp == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select your Last Menstrual Period (LMP)')),
      );
      return;
    }
    final userId = ref.read(profileProvider)?.phoneNumber ?? 'local';
    final next = _ancStarted ? _nextAncBooking : (_nextAncBooking ??
        DateTime.now().add(const Duration(days: 7)));
    final preg = pregnancyFromForm(
      userId: userId,
      numberOfPregnancies: _int(_numPregnancies, 1),
      termDeliveries: _int(_termDeliveries, 0),
      pretermDeliveries: _int(_pretermDeliveries, 0),
      miscarriages: _int(_miscarriages, 0),
      stillBirths: _int(_stillBirths, 0),
      childrenLiving: _int(_childrenLiving, 0),
      lastMenstrualPeriod: _lmp!,
      ancStarted: _ancStarted,
      lastAncCheckup: _ancStarted ? _lastAncCheckup : null,
      nextAncBooking: next,
    );
    await ref.read(pregnancyProvider.notifier).save(preg);
    if (mounted) context.push(Routes.circleOfSupport);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pregnancy Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Your pregnancy information',
                style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text('Step 2 of 3', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 24),
            TextField(
              controller: _numPregnancies,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Number of pregnancies (incl. current)',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _termDeliveries,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Term deliveries'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _pretermDeliveries,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Preterm deliveries'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _miscarriages,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Miscarriages'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _stillBirths,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Still births'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _childrenLiving,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Children living'),
            ),
            const SizedBox(height: 20),
            InkWell(
              onTap: _pickLmp,
              borderRadius: BorderRadius.circular(16),
              child: InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'LMP (first day of last period)',
                  prefixIcon: Icon(Icons.calendar_today_outlined),
                ),
                child: Text(_lmp != null
                    ? '${_lmp!.day}/${_lmp!.month}/${_lmp!.year}'
                    : 'Tap to select'),
              ),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              value: _ancStarted,
              onChanged: (v) => setState(() => _ancStarted = v),
              title: const Text('ANC started?'),
              contentPadding: EdgeInsets.zero,
            ),
            if (_ancStarted) ...[
              InkWell(
                onTap: _pickLastAnc,
                borderRadius: BorderRadius.circular(16),
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Last check-up date',
                    prefixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                  child: Text(_lastAncCheckup != null
                      ? '${_lastAncCheckup!.day}/${_lastAncCheckup!.month}/${_lastAncCheckup!.year}'
                      : 'Tap to select'),
                ),
              ),
              const SizedBox(height: 12),
            ],
            InkWell(
              onTap: _pickNextAnc,
              borderRadius: BorderRadius.circular(16),
              child: InputDecorator(
                decoration: const InputDecoration(
                  labelText: _ancStarted
                      ? 'Next ANC booking'
                      : 'Suggested ANC booking (next 7 days)',
                  prefixIcon: Icon(Icons.event_outlined),
                ),
                child: Text(_nextAncBooking != null
                    ? '${_nextAncBooking!.day}/${_nextAncBooking!.month}/${_nextAncBooking!.year}'
                    : 'Tap to select'),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _onNext,
                child: const Text('Next'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
