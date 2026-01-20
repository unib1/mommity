import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../application/providers/auth_provider.dart';
import '../../../../application/providers/community_provider.dart';
import '../../../../application/providers/profile_provider.dart';
import '../../../../config/constants/app_constants.dart';
import '../../../../config/theme/app_theme.dart';

class CommunityScreen extends ConsumerStatefulWidget {
  const CommunityScreen({super.key});

  @override
  ConsumerState<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends ConsumerState<CommunityScreen> {
  String _regionFilter = '';

  @override
  void initState() {
    super.initState();
    _regionFilter = AppConstants.communityRegions.first;
  }

  @override
  Widget build(BuildContext context) {
    final isGuest = ref.watch(authProvider).isGuest;
    final posts = ref.watch(communityProvider);
    final filtered = _regionFilter.isEmpty
        ? posts
        : posts.where((p) => p.region == _regionFilter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mommity Community'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: DropdownButton<String>(
              value: _regionFilter.isEmpty ? AppConstants.communityRegions.first : _regionFilter,
              isDense: true,
              underline: const SizedBox(),
              items: AppConstants.communityRegions
                  .map((r) => DropdownMenuItem(value: r, child: Text(r, style: const TextStyle(fontSize: 14))))
                  .toList(),
              onChanged: (v) => setState(() => _regionFilter = v ?? AppConstants.communityRegions.first),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (isGuest)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.accentPink.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "You're in Preview Mode. Log in to participate in discussions.",
                textAlign: TextAlign.center,
              ),
            ),
          if (isGuest) const SizedBox(height: 20),
          ...filtered.map((p) => _PostCard(
                post: p,
                canReply: !isGuest,
                onTap: () => _openPost(context, p, isGuest),
              )),
        ],
      ),
      floatingActionButton: isGuest
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _showNewPost(context),
              label: const Text('New Post'),
              icon: const Icon(Icons.add),
            ),
    );
  }

  void _openPost(BuildContext context, CommunityPost post, bool isGuest) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        expand: false,
        builder: (_, sc) => Consumer(
          builder: (ctx, ref, _) {
            final current = ref.watch(communityProvider).where((p) => p.id == post.id).firstOrNull ?? post;
            return _PostDetailSheet(
              post: current,
              canReply: !isGuest,
              scroll: sc,
              onComment: (body) async {
                final author = _anonAuthor();
                await ref.read(communityProvider.notifier).addComment(post.id, author, body);
              },
            );
          },
        ),
      ),
    );
  }

  void _showNewPost(BuildContext context) {
    final title = TextEditingController();
    final body = TextEditingController();
    var region = _regionFilter;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('New post', style: Theme.of(ctx).textTheme.headlineSmall),
                const SizedBox(height: 16),
                TextField(controller: title, decoration: const InputDecoration(labelText: 'Title')),
                const SizedBox(height: 12),
                TextField(controller: body, decoration: const InputDecoration(labelText: 'What\'s on your mind?'), maxLines: 4),
                const SizedBox(height: 12),
                DropdownButton<String>(
                  value: region,
                  items: AppConstants.communityRegions.map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
                  onChanged: (v) => setModalState(() => region = v ?? region),
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () async {
                    if (title.text.trim().isEmpty) return;
                    await ref.read(communityProvider.notifier).addPost(
                          _anonAuthor(),
                          region,
                          title.text.trim(),
                          body.text.trim(),
                        );
                    if (ctx.mounted) Navigator.of(ctx).pop();
                  },
                  child: const Text('Post'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _anonAuthor() {
    final phone = ref.read(profileProvider)?.phoneNumber ?? '';
    if (phone.length >= 4) return 'User_${phone.substring(phone.length - 4)}';
    return 'User_anon';
  }
}

class _PostCard extends StatelessWidget {
  final CommunityPost post;
  final bool canReply;
  final VoidCallback onTap;

  const _PostCard({required this.post, required this.canReply, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: AppTheme.primaryBlue.withOpacity(0.2),
                    child: Text(post.author.substring(0, 1).toUpperCase(), style: const TextStyle(color: AppTheme.primaryBlue, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(post.author, style: const TextStyle(fontWeight: FontWeight.w600)),
                        Text(
                          DateFormat('MMM d, HH:mm').format(post.createdAt),
                          style: const TextStyle(fontSize: 12, color: AppTheme.textLight),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: AppTheme.primaryBlue.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                    child: Text(post.region, style: const TextStyle(fontSize: 11, color: AppTheme.primaryBlue)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(post.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 4),
              Text(post.body, style: const TextStyle(color: AppTheme.textSecondary), maxLines: 2, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 12),
              Text('${post.comments.length} replies', style: const TextStyle(color: AppTheme.primaryBlue, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ),
    );
  }
}

class _PostDetailSheet extends StatefulWidget {
  final CommunityPost post;
  final bool canReply;
  final ScrollController scroll;
  final void Function(String body) onComment;

  const _PostDetailSheet({required this.post, required this.canReply, required this.scroll, required this.onComment});

  @override
  State<_PostDetailSheet> createState() => _PostDetailSheetState();
}

class _PostDetailSheetState extends State<_PostDetailSheet> {
  final _comment = TextEditingController();

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: widget.scroll,
      padding: const EdgeInsets.all(20),
      children: [
        Text(widget.post.title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text('${widget.post.author} · ${widget.post.region} · ${DateFormat('MMM d, y').format(widget.post.createdAt)}', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        Text(widget.post.body, style: const TextStyle(height: 1.5)),
        const SizedBox(height: 24),
        Text('Comments (${widget.post.comments.length})', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        ...widget.post.comments.map((c) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(radius: 14, child: Text(c.author.substring(0, 1).toUpperCase(), style: const TextStyle(fontSize: 12))),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(c.author, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                        Text(c.body, style: const TextStyle(fontSize: 14)),
                        Text(DateFormat('MMM d').format(c.createdAt), style: const TextStyle(fontSize: 11, color: AppTheme.textLight)),
                      ],
                    ),
                  ),
                ],
              ),
            )),
        if (widget.canReply) ...[
          const SizedBox(height: 16),
          TextField(
            controller: _comment,
            decoration: InputDecoration(
              hintText: 'Add a comment...',
              suffixIcon: IconButton(
                icon: const Icon(Icons.send),
                onPressed: () {
                  final b = _comment.text.trim();
                  if (b.isEmpty) return;
                  widget.onComment(b);
                  _comment.clear();
                },
              ),
            ),
          ),
        ],
      ],
    );
  }
}
