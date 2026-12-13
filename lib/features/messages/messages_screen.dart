import 'package:flutter/material.dart';
import '../../core/widgets/vyro_avatar.dart';
import '../../core/theme/vyro_theme.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});
  static const people = [
    ['Sara Al-Mansouri',"That's amazing! ✨",'2m'],
    ['Omar Khalid','See you soon!','12m'],
    ['Noura Design','Sent a photo','1h'],
    ['Ahmed Rashed','Sounds great 👍','2h'],
    ['Layla Hassan','Can you share the link?','3h'],
    ['Mohammed Tariq','🔥 💯','4h'],
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Messages', style: TextStyle(fontWeight: FontWeight.w700)),
      actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.edit_square))]),
    body: Column(children: [
      Padding(padding: const EdgeInsets.all(16), child: TextField(decoration: const InputDecoration(
        prefixIcon: Icon(Icons.search), hintText: 'Search messages…'))),
      const Padding(padding: EdgeInsets.symmetric(horizontal: 18), child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          _TabLabel('Primary', true), _TabLabel('General', false), _TabLabel('Requests  3', false),
        ])),
      const Divider(color: VyroColors.graphite),
      Expanded(child: ListView.builder(itemCount: people.length, itemBuilder: (_, i) {
        final p = people[i];
        return ListTile(leading: const VyroAvatar(size: 48), title: Text(p[0], style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(p[1], style: const TextStyle(color: VyroColors.muted)),
          trailing: Text(p[2], style: const TextStyle(fontSize: 11, color: VyroColors.muted)));
      })),
    ]),
  );
}
class _TabLabel extends StatelessWidget {
  final String label; final bool selected;
  const _TabLabel(this.label, this.selected);
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.symmetric(vertical: 12),
    child: Text(label, style: TextStyle(fontSize: 12, fontWeight: selected ? FontWeight.bold : FontWeight.normal,
      color: selected ? Colors.white : VyroColors.muted)));
}
