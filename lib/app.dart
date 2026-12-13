import 'package:flutter/material.dart';
import 'core/theme/vyro_theme.dart';
import 'features/feed/feed_screen.dart';
import 'features/reels/reels_screen.dart';
import 'features/messages/messages_screen.dart';
import 'features/profile/profile_screen.dart';
import 'features/auth/sign_in_screen.dart';

class VyroApp extends StatelessWidget {
  const VyroApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'VYRO',
    debugShowCheckedModeBanner: false,
    theme: VyroTheme.dark,
    home: const SignInScreen(),
  );
}

class VyroShell extends StatefulWidget {
  const VyroShell({super.key});
  @override
  State<VyroShell> createState() => _VyroShellState();
}

class _VyroShellState extends State<VyroShell> {
  int index = 0;
  final pages = const [
    FeedScreen(), ReelsScreen(), MessagesScreen(), ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(index: index, children: pages),
    bottomNavigationBar: NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (value) => setState(() => index = value),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.play_circle_outline), selectedIcon: Icon(Icons.play_circle), label: 'Reels'),
        NavigationDestination(icon: Icon(Icons.send_outlined), selectedIcon: Icon(Icons.send), label: 'Messages'),
        NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
      ],
    ),
  );
}
