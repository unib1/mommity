import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../application/providers/checklist_provider.dart';
import '../../../../config/theme/app_theme.dart';
import '../../../../data/repositories/birth_checklist_repository.dart';

class BirthPreparednessScreen extends ConsumerStatefulWidget {
  const BirthPreparednessScreen({super.key});

  @override
  State<BirthPreparednessScreen> createState() => _BirthPreparednessScreenState();
}

class _BirthPreparednessScreenState extends ConsumerState<BirthPreparednessScreen> {
  final Map<String, TextEditingController> _notesControllers = {};

  @override
  void dispose() {
    for (final c in _notesControllers.values) c.dispose();
    super.dispose();
  }

  TextEditingController _notesFor(String id) {
    return _notesControllers.putIfAbsent(id, () => TextEditingController());
  }

  @override
  Widget build(BuildContext context) {
    final checklistState = ref.watch(checklistProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Birth Preparedness')),
      body: FutureBuilder<List<BirthChecklistCategory>>(
        future: BirthChecklistRepository.load(),
        builder: (context, sn) {
          if (!sn.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final categories = sn.data!;
          var total = 0;
          var completed = 0;
          for (final c in categories) {
            for (final i in c.items) {
              total++;
              if ((checklistState[i.id]?.checked ?? false)) completed++;
            }
          }
          final progress = total > 0 ? completed / total : 0.0;

          return Column(
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                color: AppTheme.primaryBlue.withOpacity(0.1),
                child: Column(
                  children: [
                    Text(
                      '$completed of $total items complete',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: Colors.white,
                      valueColor: const AlwaysStoppedAnimation(AppTheme.primaryBlue),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${(progress * 100).toStringAsFixed(0)}%',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.share),
                title: const Text('Share status with partner'),
                subtitle: const Text('Coming soon'),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Share with partner will be available soon.')),
                  );
                },
              ),
              const Divider(height: 1),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    for (final cat in categories) ...[
                      Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        child: Text(
                          cat.category,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryBlue,
                              ),
                        ),
                      ),
                      for (final item in cat.items) _ItemTile(
                        item: item,
                        checked: checklistState[item.id]?.checked ?? false,
                        notes: checklistState[item.id]?.notes ?? '',
                        notesController: _notesFor(item.id),
                        onChanged: (checked, notes) {
                          ref.read(checklistProvider.notifier).setItem(item.id, checked, notes);
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ItemTile extends StatefulWidget {
  final BirthChecklistItem item;
  final bool checked;
  final String notes;
  final TextEditingController notesController;
  final void Function(bool checked, String notes) onChanged;

  const _ItemTile({
    required this.item,
    required this.checked,
    required this.notes,
    required this.notesController,
    required this.onChanged,
  });

  @override
  State<_ItemTile> createState() => _ItemTileState();
}

class _ItemTileState extends State<_ItemTile> {
  bool _showNotes = false;

  @override
  void initState() {
    super.initState();
    if (widget.notes.isNotEmpty) {
      widget.notesController.text = widget.notes;
      _showNotes = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CheckboxListTile(
            value: widget.checked,
            onChanged: (v) => widget.onChanged(v ?? false, widget.notesController.text.trim()),
            title: Text(widget.item.title, style: const TextStyle(fontWeight: FontWeight.w500)),
            subtitle: Text(widget.item.description, style: Theme.of(context).textTheme.bodySmall),
            activeColor: AppTheme.primaryBlue,
            controlAffinity: ListTileControlAffinity.leading,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextButton.icon(
                  onPressed: () => setState(() => _showNotes = !_showNotes),
                  icon: Icon(_showNotes ? Icons.expand_less : Icons.notes, size: 18),
                  label: Text(_showNotes ? 'Hide notes' : 'Add notes'),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 32),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
                if (_showNotes)
                  TextField(
                    controller: widget.notesController,
                    decoration: const InputDecoration(
                      hintText: 'Optional notes...',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                    onChanged: (_) => widget.onChanged(widget.checked, widget.notesController.text.trim()),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
