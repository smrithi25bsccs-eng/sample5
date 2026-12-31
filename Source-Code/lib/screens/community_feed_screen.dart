import 'package:flutter/material.dart';

class CommunityFeedScreen extends StatefulWidget {
  final String userName;

  const CommunityFeedScreen({
    super.key,
    this.userName = 'You',
  });

  @override
  State<CommunityFeedScreen> createState() => _CommunityFeedScreenState();
}

class _CommunityFeedScreenState extends State<CommunityFeedScreen> {
  final List<_FeedPost> _posts = [
    _FeedPost(
      id: 'fp_1',
      author: 'Maya R.',
      timeAgo: '2h ago',
      caption: 'Restocked our Little Library with 12 children\'s books and warm notes inside each cover!',
      photoLabel: 'little_library.jpg',
      likes: 24,
      comments: ['So thoughtful!', 'I\'ll drop off a few novels tomorrow.'],
    ),
    _FeedPost(
      id: 'fp_2',
      author: 'Aarav M.',
      timeAgo: '5h ago',
      caption: 'Helped my neighbour carry groceries up the stairs and watered their balcony plants.',
      likes: 18,
      comments: ['Small acts make the biggest difference.'],
    ),
    _FeedPost(
      id: 'fp_3',
      author: 'Liam K.',
      timeAgo: '1d ago',
      caption: 'Morning cleanup at Riverbend Trail — filled 3 bags of recyclables with friends.',
      photoLabel: 'riverbend_cleanup.jpg',
      likes: 41,
      comments: ['Thank you for keeping our trail clean!'],
    ),
  ];

  void _openNewPostSheet() {
    final captionCtrl = TextEditingController();
    String? photoLabel;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                0,
                20,
                MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Share a Kindness Moment',
                    style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: captionCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'What kindness did you share?',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.photo_camera_outlined, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          photoLabel ?? 'Add a photo (optional)',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (photoLabel != null)
                        IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          onPressed: () => setModalState(() => photoLabel = null),
                        )
                      else
                        TextButton(
                          onPressed: () => setModalState(
                            () => photoLabel = 'kindness_${DateTime.now().millisecond}.jpg',
                          ),
                          child: const Text('Attach Photo'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        if (captionCtrl.text.trim().isEmpty) return;
                        setState(() {
                          _posts.insert(
                            0,
                            _FeedPost(
                              id: 'fp_${DateTime.now().millisecondsSinceEpoch}',
                              author: widget.userName,
                              timeAgo: 'Just now',
                              caption: captionCtrl.text.trim(),
                              photoLabel: photoLabel,
                              likes: 0,
                              comments: [],
                            ),
                          );
                        });
                        Navigator.pop(ctx);
                      },
                      child: const Text('Post to Community'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _openCommentsSheet(_FeedPost post) {
    final commentCtrl = TextEditingController();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                0,
                20,
                MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Comments (${post.comments.length})',
                    style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  if (post.comments.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Text('No comments yet. Be the first to encourage them!'),
                    )
                  else
                    ...post.comments.map(
                      (c) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            const Icon(Icons.chat_bubble_outline, size: 16),
                            const SizedBox(width: 8),
                            Expanded(child: Text(c)),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: commentCtrl,
                          decoration: const InputDecoration(
                            hintText: 'Write a kind comment...',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filled(
                        icon: const Icon(Icons.send),
                        onPressed: () {
                          final text = commentCtrl.text.trim();
                          if (text.isEmpty) return;
                          setState(() => post.comments.add(text));
                          setModalState(() {});
                          commentCtrl.clear();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Community Feed'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        itemCount: _posts.length,
        itemBuilder: (context, index) {
          final post = _posts[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: cs.primaryContainer,
                          child: Text(
                            post.author.isNotEmpty ? post.author[0].toUpperCase() : 'K',
                            style: TextStyle(
                              color: cs.onPrimaryContainer,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(post.author, style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text(
                              post.timeAgo,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: cs.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(post.caption, style: theme.textTheme.bodyMedium),
                    if (post.photoLabel != null) ...[
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
                        decoration: BoxDecoration(
                          color: cs.secondaryContainer.withValues(alpha: 0.45),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.photo_outlined, color: cs.onSecondaryContainer),
                            const SizedBox(width: 8),
                            Text(
                              post.photoLabel!,
                              style: TextStyle(color: cs.onSecondaryContainer),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        TextButton.icon(
                          onPressed: () {
                            setState(() {
                              post.isLiked = !post.isLiked;
                              post.likes += post.isLiked ? 1 : -1;
                            });
                          },
                          icon: Icon(
                            post.isLiked ? Icons.favorite : Icons.favorite_border,
                            color: post.isLiked ? cs.primary : null,
                            size: 20,
                          ),
                          label: Text('${post.likes}'),
                        ),
                        const SizedBox(width: 8),
                        TextButton.icon(
                          onPressed: () => _openCommentsSheet(post),
                          icon: const Icon(Icons.chat_bubble_outline, size: 20),
                          label: Text('${post.comments.length}'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openNewPostSheet,
        icon: const Icon(Icons.add_comment_outlined),
        label: const Text('Share'),
      ),
    );
  }
}

class _FeedPost {
  final String id;
  final String author;
  final String timeAgo;
  final String caption;
  final String? photoLabel;
  int likes;
  bool isLiked;
  final List<String> comments;

  _FeedPost({
    required this.id,
    required this.author,
    required this.timeAgo,
    required this.caption,
    this.photoLabel,
    required this.likes,
    this.isLiked = false,
    required this.comments,
  });
}
