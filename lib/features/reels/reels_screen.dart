import 'package:flutter/material.dart';
import '../../core/theme/vyro_theme.dart';

class ReelsScreen extends StatelessWidget {
  const ReelsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('VYRO SHORTS', style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.w700)),
      actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.camera_alt_outlined))]),
    body: PageView.builder(itemCount: 3, scrollDirection: Axis.vertical, itemBuilder: (context, index) => Stack(
      fit: StackFit.expand, children: [
        Image.network('https://images.unsplash.com/photo-1519608487953-e999c86e7455?w=1000',
          fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: VyroColors.surface)),
        const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: [Colors.black26, Colors.transparent, Colors.black87]))),
        const Center(child: Icon(Icons.play_circle_outline, size: 64, color: Colors.white70)),
        Positioned(left: 18, right: 86, bottom: 28, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('@vyro_creator', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8), const Text('A new perspective. Create your moment. #VYRO'),
          const SizedBox(height: 8), const Row(children: [Icon(Icons.music_note, size: 16), Text(' Original audio · VYRO')]),
        ])),
        Positioned(right: 16, bottom: 35, child: Column(children: [
          _Action(icon: Icons.favorite_border, label: '42.9K'),
          _Action(icon: Icons.mode_comment_outlined, label: '1.2K'),
          _Action(icon: Icons.send_outlined, label: 'Share'),
          _Action(icon: Icons.more_horiz, label: ''),
        ])),
      ],
    )),
  );
}
class _Action extends StatelessWidget {
  final IconData icon; final String label;
  const _Action({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 18),
    child: Column(children: [Icon(icon, size: 29), if (label.isNotEmpty) Text(label, style: const TextStyle(fontSize: 11))]));
}
