import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/constants/app_constants.dart';
import '../../data/datasources/local_storage.dart';

class CommunityPost {
  final String id;
  final String author;
  final String region;
  final String title;
  final String body;
  final DateTime createdAt;
  final List<CommunityComment> comments;

  CommunityPost({
    required this.id,
    required this.author,
    required this.region,
    required this.title,
    required this.body,
    required this.createdAt,
    List<CommunityComment>? comments,
  }) : comments = comments ?? [];

  Map<String, dynamic> toJson() => {
        'id': id,
        'author': author,
        'region': region,
        'title': title,
        'body': body,
        'createdAt': createdAt.toIso8601String(),
        'comments': comments.map((c) => c.toJson()).toList(),
      };

  factory CommunityPost.fromJson(Map<String, dynamic> j) {
    return CommunityPost(
      id: j['id'] as String? ?? '',
      author: j['author'] as String? ?? 'Anonymous',
      region: j['region'] as String? ?? '',
      title: j['title'] as String? ?? '',
      body: j['body'] as String? ?? '',
      createdAt: j['createdAt'] != null ? DateTime.parse(j['createdAt'] as String) : DateTime.now(),
      comments: (j['comments'] as List<dynamic>? ?? [])
          .map((c) => CommunityComment.fromJson(c as Map<String, dynamic>))
          .toList(),
    );
  }
}

class CommunityComment {
  final String author;
  final String body;
  final DateTime createdAt;

  CommunityComment({required this.author, required this.body, required this.createdAt});

  Map<String, dynamic> toJson() => {
        'author': author,
        'body': body,
        'createdAt': createdAt.toIso8601String(),
      };

  factory CommunityComment.fromJson(Map<String, dynamic> j) {
    return CommunityComment(
      author: j['author'] as String? ?? 'Anonymous',
      body: j['body'] as String? ?? '',
      createdAt: j['createdAt'] != null ? DateTime.parse(j['createdAt'] as String) : DateTime.now(),
    );
  }
}

List<CommunityPost> _demoPosts() => [
      CommunityPost(
        id: 'd1',
        author: 'User_7f2a',
        region: 'Centre',
        title: 'First-time mom here!',
        body: 'Anyone else feeling nervous about delivery?',
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
        comments: [
          CommunityComment(author: 'User_9b1c', body: 'Same here! We got this.', createdAt: DateTime.now().subtract(const Duration(hours: 3))),
        ],
      ),
      CommunityPost(
        id: 'd2',
        author: 'User_3e4d',
        region: 'Littoral',
        title: 'Best pregnancy snacks?',
        body: 'Share your favorite healthy snacks',
        createdAt: DateTime.now().subtract(const Duration(hours: 12)),
        comments: [],
      ),
      CommunityPost(
        id: 'd3',
        author: 'User_a8c2',
        region: 'West',
        title: 'Morning sickness tips',
        body: 'What helped you get through it?',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        comments: [
          CommunityComment(author: 'User_1b3e', body: 'Ginger tea and small meals!', createdAt: DateTime.now().subtract(const Duration(hours: 20))),
          CommunityComment(author: 'User_5f7d', body: 'Crackers by the bed.', createdAt: DateTime.now().subtract(const Duration(hours: 18))),
        ],
      ),
    ];

class CommunityNotifier extends Notifier<List<CommunityPost>> {
  @override
  List<CommunityPost> build() {
    try {
      final raw = LocalStorage.communityPostsJson;
      if (raw == '[]' || raw.isEmpty) return _demoPosts();
      final list = jsonDecode(raw) as List<dynamic>? ?? [];
      return list.map((e) => CommunityPost.fromJson(e as Map<String, dynamic>)).toList();
    } catch (_) {
      return _demoPosts();
    }
  }

  Future<void> _persist(List<CommunityPost> list) async {
    await LocalStorage.setCommunityPostsJson(jsonEncode(list.map((e) => e.toJson()).toList()));
    state = List.from(list);
  }

  Future<void> addPost(String author, String region, String title, String body) async {
    final id = 'p_${DateTime.now().millisecondsSinceEpoch}';
    final list = List<CommunityPost>.from(state);
    list.insert(0, CommunityPost(id: id, author: author, region: region, title: title, body: body, createdAt: DateTime.now()));
    await _persist(list);
  }

  Future<void> addComment(String postId, String author, String body) async {
    final list = List<CommunityPost>.from(state);
    final i = list.indexWhere((p) => p.id == postId);
    if (i < 0) return;
    final p = list[i];
    final updated = CommunityPost(
      id: p.id,
      author: p.author,
      region: p.region,
      title: p.title,
      body: p.body,
      createdAt: p.createdAt,
      comments: [...p.comments, CommunityComment(author: author, body: body, createdAt: DateTime.now())],
    );
    list[i] = updated;
    await _persist(list);
  }
}

final communityProvider = NotifierProvider<CommunityNotifier, List<CommunityPost>>(CommunityNotifier.new);
