import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../application/providers/profile_provider.dart';
import '../../../../config/constants/app_constants.dart';
import '../../../../config/theme/app_theme.dart';

class DangerCheckerScreen extends ConsumerStatefulWidget {
  const DangerCheckerScreen({super.key});

  @override
  ConsumerState<DangerCheckerScreen> createState() => _DangerCheckerScreenState();
}

class _DangerCheckerScreenState extends ConsumerState<DangerCheckerScreen> {
  final _complaint = TextEditingController();
  final _whenStarted = TextEditingController();
  final _selfMedication = TextEditingController();
  double _intensity = 5;
  String? _severity;
  String? _whatToDo;

  @override
  void dispose() {
    _complaint.dispose();
    _whenStarted.dispose();
    _selfMedication.dispose();
    super.dispose();
  }

  void _check() {
    final c = _complaint.text.trim().toLowerCase();
    final i = _intensity.round();
    String severity = AppConstants.severityLow;
    if (i >= 8 ||
        c.contains('bleeding') ||
        c.contains('blood') ||
        c.contains('severe') ||
        c.contains('heavy') ||
        c.contains('fever') ||
        c.contains('unconscious') ||
        c.contains("can't feel") ||
        c.contains('no movement') ||
        c.contains('vision') ||
        c.contains('blur') ||
        c.contains('swelling') && (c.contains('face') || c.contains('hand'))) {
      severity = AppConstants.severityHigh;
    } else if (i >= 5 ||
        c.contains('pain') ||
        c.contains('headache') ||
        c.contains('vomiting') ||
        c.contains('vomit') ||
        c.contains('dizzy') ||
        c.contains('swelling') ||
        c.contains('discharge') ||
        c.contains('contraction')) {
      severity = AppConstants.severityModerate;
    }
    String whatToDo;
    if (severity == AppConstants.severityHigh) {
      whatToDo =
          'Seek care immediately. Call your emergency contact, have someone take you to the nearest hospital, or call for an ambulance. This is based on the information you gave—a healthcare provider must see you.';
    } else if (severity == AppConstants.severityModerate) {
      whatToDo =
          'Contact your healthcare provider or ANC clinic as soon as you can. If you cannot reach them, consider going to the nearest health facility. Do not wait if symptoms worsen.';
    } else {
      whatToDo =
          'Monitor your symptoms. Rest and stay hydrated. If anything changes or worsens, contact your healthcare provider or go to the nearest facility.';
    }
    setState(() {
      _severity = severity;
      _whatToDo = whatToDo;
    });
  }

  void _callEmergency() {
    final phone = ref.read(profileProvider)?.emergencyContactPhone;
    if (phone != null && phone.isNotEmpty) {
      // In a real app: launchUrl(Uri.parse('tel:$phone'));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Calling emergency: $phone (stub)')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No emergency contact saved. Add one in Settings or Account.')),
      );
    }
  }

  void _callFacility() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Call nearest facility (stub). Save your facility number in Settings.')),
    );
  }

  void _sendSmsPartner() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Send SMS to partner (stub). Will be available when connected.')),
    );
  }

  void _viewOfflineInstructions() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.3,
        maxChildSize: 0.95,
        expand: false,
        builder: (_, sc) => ListView(
          controller: sc,
          padding: const EdgeInsets.all(24),
          children: [
            Text('When to seek care immediately', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            const Text(
              '• Severe abdominal pain\n'
              '• Heavy vaginal bleeding (soaking a pad in an hour)\n'
              '• Severe headache with vision changes\n'
              '• High fever (above 38°C)\n'
              '• Sudden swelling of face, hands, or feet\n'
              '• No fetal movement for 12+ hours (after 20 weeks)\n'
              '• Unconsciousness or fits\n\n'
              'Call your emergency contact and go to the nearest facility. '
              'Read more in the Learn section: Danger Signs.',
              style: TextStyle(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isHigh = _severity == AppConstants.severityHigh;
    return Scaffold(
      appBar: AppBar(title: const Text('Danger Sign Checker')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.warningYellow.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: AppTheme.warningYellow),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'This is advisory only, not a diagnosis. Always consult a doctor.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text('How are you feeling today?', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 20),
            TextField(
              controller: _complaint,
              decoration: const InputDecoration(
                labelText: 'Describe your complaint',
                hintText: 'e.g., Headache, bleeding, etc.',
              ),
            ),
            const SizedBox(height: 20),
            Text('Pain intensity (1–10)', style: Theme.of(context).textTheme.titleMedium),
            Slider(
              value: _intensity,
              min: 1,
              max: 10,
              divisions: 9,
              label: '${_intensity.round()}',
              onChanged: (v) => setState(() => _intensity = v),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _whenStarted,
              decoration: const InputDecoration(
                labelText: 'When did this start?',
                hintText: 'e.g., 2 hours ago',
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _selfMedication,
              decoration: const InputDecoration(
                labelText: 'Any self-medication?',
                hintText: 'List any medications taken',
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _check,
                child: const Text('Check Symptoms'),
              ),
            ),
            if (_severity != null && _whatToDo != null) ...[
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isHigh
                      ? AppTheme.dangerRed.withOpacity(0.12)
                      : (_severity == AppConstants.severityModerate
                          ? AppTheme.warningYellow.withOpacity(0.12)
                          : AppTheme.successGreen.withOpacity(0.12)),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isHigh
                        ? AppTheme.dangerRed
                        : (_severity == AppConstants.severityModerate
                            ? AppTheme.warningYellow
                            : AppTheme.successGreen),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          isHigh ? Icons.error : Icons.warning_amber_rounded,
                          color: isHigh ? AppTheme.dangerRed : AppTheme.warningYellow,
                          size: 28,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Risk: ${_severity!.toUpperCase()}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: isHigh ? AppTheme.dangerRed : AppTheme.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text('What to do now', style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 6),
                    Text(_whatToDo!, style: const TextStyle(height: 1.4)),
                    if (isHigh) ...[
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          FilledButton.icon(
                            onPressed: _callEmergency,
                            icon: const Icon(Icons.phone, size: 18),
                            label: const Text('Call emergency'),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppTheme.dangerRed,
                              foregroundColor: Colors.white,
                            ),
                          ),
                          FilledButton.icon(
                            onPressed: _callFacility,
                            icon: const Icon(Icons.local_hospital, size: 18),
                            label: const Text('Call facility'),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppTheme.dangerRed,
                              foregroundColor: Colors.white,
                            ),
                          ),
                          FilledButton.icon(
                            onPressed: _sendSmsPartner,
                            icon: const Icon(Icons.sms, size: 18),
                            label: const Text('SMS partner'),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppTheme.dangerRed,
                              foregroundColor: Colors.white,
                            ),
                          ),
                          FilledButton.icon(
                            onPressed: _viewOfflineInstructions,
                            icon: const Icon(Icons.menu_book, size: 18),
                            label: const Text('Offline instructions'),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppTheme.dangerRed,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
