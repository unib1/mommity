import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../application/providers/auth_provider.dart';
import '../../../../application/providers/circle_provider.dart';
import '../../../../config/routes/app_router.dart';

class CircleOfSupportScreen extends ConsumerStatefulWidget {
  const CircleOfSupportScreen({super.key});

  @override
  ConsumerState<CircleOfSupportScreen> createState() =>
      _CircleOfSupportScreenState();
}

class _CircleOfSupportScreenState extends ConsumerState<CircleOfSupportScreen> {
  final _names = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];
  final _phones = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];

  @override
  void initState() {
    super.initState();
    final list = ref.read(circleProvider);
    for (var i = 0; i < list.length && i < 3; i++) {
      _names[i].text = list[i]['name'] ?? '';
      _phones[i].text = list[i]['phone'] ?? '';
    }
  }

  @override
  void dispose() {
    for (final c in _names) c.dispose();
    for (final c in _phones) c.dispose();
    super.dispose();
  }

  void _onComplete() async {
    final list = <Map<String, String>>[];
    for (var i = 0; i < 3; i++) {
      final n = _names[i].text.trim();
      final p = _phones[i].text.trim();
      if (n.isNotEmpty || p.isNotEmpty) {
        list.add({'name': n, 'phone': p});
      }
    }
    await ref.read(circleProvider.notifier).save(list);
    await ref.read(authProvider.notifier).completeOnboarding();
    if (mounted) context.go(Routes.main);
  }

  void _onSkip() async {
    await ref.read(authProvider.notifier).completeOnboarding();
    if (mounted) context.go(Routes.main);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Circle of Support')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('You do not have to do this alone',
                style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text('Step 3 of 3', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 24),
            Text(
              'Add up to 3 partners or guardians who can support you through this journey.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            for (var i = 0; i < 3; i++) ...[
              Text('Partner ${i + 1}', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              TextField(
                controller: _names[i],
                decoration: InputDecoration(
                  labelText: 'Name',
                  hintText: 'Optional',
                  prefixIcon: const Icon(Icons.person_outline),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _phones[i],
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'Phone',
                  hintText: 'Optional',
                  prefixIcon: const Icon(Icons.phone_outlined),
                ),
              ),
              const SizedBox(height: 20),
            ],
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _onComplete,
                child: const Text('Complete Setup'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: TextButton(
                onPressed: _onSkip,
                child: const Text('Skip for now'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
