import 'package:flutter/material.dart';
import '../../core/theme/vyro_theme.dart';
import '../../core/widgets/vyro_avatar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Profile'), actions: [
      IconButton(onPressed: () {}, icon: const Icon(Icons.more_horiz)),
    ]),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      Row(children: [
        const VyroAvatar(size: 88),
        const Spacer(),
        _Stat('247','Posts'), _Stat('482K','Followers'), _Stat('312','Following'),
      ]),
      const SizedBox(height: 18),
      const Text('Shouqi Al-Amri', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const Text('@shouqi.alamri', style: TextStyle(color: VyroColors.muted)),
      const SizedBox(height: 10),
      const Text('Dream • Create • Share\\nBuilding a better tomorrow with VYRO.'),
      const SizedBox(height: 8),
      const Row(children: [Icon(Icons.link, size: 17), SizedBox(width: 6), Text('vyro.app')]),
      const SizedBox(height: 16),
      Row(children: [
        Expanded(child: FilledButton(onPressed: () {}, child: const Text('Edit Profile'))),
        const SizedBox(width: 8),
        IconButton.filledTonal(onPressed: () {}, icon: const Icon(Icons.person_add_alt_1)),
      ]),
      const SizedBox(height: 14),
      const Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        _Highlight('Travel'), _Highlight('Ideas'), _Highlight('Projects'), _Highlight('Life'), _Highlight('New'),
      ]),
      const SizedBox(height: 20),
      const Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        Icon(Icons.grid_on), Icon(Icons.play_circle_outline), Icon(Icons.person_pin_outlined),
      ]),
      const SizedBox(height: 12),
      GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        itemCount: 6, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 2, mainAxisSpacing: 2),
        itemBuilder: (_, i) => Container(color: [const Color(0xFF33333A), const Color(0xFF1D1D22), const Color(0xFF55555B)][i % 3],
          child: const Icon(Icons.image_outlined, color: Colors.white54, size: 30))),
    ]),
  );
}
class _Stat extends StatelessWidget {
  final String number, label;
  const _Stat(this.number, this.label);
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(left: 12),
    child: Column(children: [Text(number, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      Text(label, style: const TextStyle(fontSize: 11, color: VyroColors.muted))]));
}
class _Highlight extends StatelessWidget {
  final String label;
  const _Highlight(this.label);
  @override
  Widget build(BuildContext context) => Column(children: [
    Container(width: 53, height: 53, decoration: BoxDecoration(shape: BoxShape.circle,
      border: Border.all(color: VyroColors.silver), color: VyroColors.surface),
      child: const Icon(Icons.auto_awesome_outlined, size: 20)),
    const SizedBox(height: 5), Text(label, style: const TextStyle(fontSize: 10)),
  ]);
}
