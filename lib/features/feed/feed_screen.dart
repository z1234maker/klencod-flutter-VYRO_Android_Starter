import 'package:flutter/material.dart';
import '../../core/theme/vyro_theme.dart';
import '../../core/widgets/vyro_avatar.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});
  static const posts = [
    {'name':'alex.moon','place':'Tokyo, Japan','caption':'Dream bigger. ✨','likes':'24.7K','comments':'842',
      'image':'https://images.unsplash.com/photo-1519608487953-e999c86e7455?w=1200'},
    {'name':'vyro_official','place':'4h ago','caption':'Create. Share. Explode. 🚀','likes':'8.2K','comments':'316',
      'image':'https://images.unsplash.com/photo-1519608487953-e999c86e7455?w=1200'},
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Row(children: [
      Text('◢', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
      SizedBox(width: 6), Text('VYRO', style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.w800)),
    ]), actions: [
      IconButton(onPressed: () {}, icon: const Icon(Icons.add_box_outlined)),
      IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
    ]),
    body: ListView(children: [
      SizedBox(height: 112, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 12),
        children: const [
          _Story(name:'Your Story', add:true), _Story(name:'Travel'), _Story(name:'Design'), _Story(name:'Tech'), _Story(name:'Nature'),
        ])),
      Padding(padding: const EdgeInsets.fromLTRB(16, 4, 16, 14), child: Row(children: [
        const VyroAvatar(size: 36), const SizedBox(width: 10),
        Expanded(child: Container(padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
          decoration: BoxDecoration(color: VyroColors.surface, borderRadius: BorderRadius.circular(24)),
          child: const Text("What's on your mind?", style: TextStyle(color: VyroColors.muted)))),
        IconButton(onPressed: () {}, icon: const Icon(Icons.image_outlined)),
      ])),
      for (final post in posts) _Post(post: post),
    ]),
  );
}

class _Story extends StatelessWidget {
  final String name; final bool add;
  const _Story({required this.name, this.add = false});
  @override
  Widget build(BuildContext context) => Container(width: 76, margin: const EdgeInsets.only(right: 8),
    child: Column(children: [
      Stack(alignment: Alignment.bottomRight, children: [
        Container(padding: const EdgeInsets.all(2), decoration: BoxDecoration(shape: BoxShape.circle,
          border: Border.all(color: VyroColors.silver, width: 1.4)),
          child: const VyroAvatar(size: 54)),
        if (add) const CircleAvatar(radius: 10, backgroundColor: Colors.white, child: Icon(Icons.add, size: 14, color: Colors.black)),
      ]),
      const SizedBox(height: 5), Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11)),
    ]));
}

class _Post extends StatefulWidget {
  final Map<String,String> post;
  const _Post({required this.post});
  @override
  State<_Post> createState() => _PostState();
}
class _PostState extends State<_Post> {
  bool liked = false, saved = false;
  @override
  Widget build(BuildContext context) {
    final p = widget.post;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(padding: const EdgeInsets.fromLTRB(16, 8, 12, 10), child: Row(children: [
        const VyroAvatar(size: 38), const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [Text(p['name']!, style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(width: 4), const Icon(Icons.verified, color: VyroColors.silver, size: 14)]),
          Text(p['place']!, style: const TextStyle(color: VyroColors.muted, fontSize: 11)),
        ])),
        IconButton(onPressed: () {}, icon: const Icon(Icons.more_horiz)),
      ])),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Text(p['caption']!)),
      const SizedBox(height: 10),
      AspectRatio(aspectRatio: 1.12, child: Image.network(p['image']!, fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(color: VyroColors.surface, child: const Icon(Icons.image, size: 60)))),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), child: Row(children: [
        IconButton(onPressed: () => setState(() => liked = !liked),
          icon: Icon(liked ? Icons.favorite : Icons.favorite_border, color: liked ? Colors.redAccent : null)),
        Text(liked ? '24.8K' : p['likes']!, style: const TextStyle(fontSize: 12)),
        IconButton(onPressed: () {}, icon: const Icon(Icons.mode_comment_outlined)), Text(p['comments']!, style: const TextStyle(fontSize: 12)),
        IconButton(onPressed: () {}, icon: const Icon(Icons.send_outlined)),
        const Spacer(),
        IconButton(onPressed: () => setState(() => saved = !saved), icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border)),
      ])),
      const Divider(color: Color(0xFF222226), height: 12),
    ]);
  }
}
