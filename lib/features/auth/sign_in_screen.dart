import 'package:flutter/material.dart';
import '../../app.dart';
import '../../core/theme/vyro_theme.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool createAccount = false;
  bool busy = false;
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  void dispose() { email.dispose(); password.dispose(); super.dispose(); }

  Future<void> continueDemo() async {
    setState(() => busy = true);
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (!mounted) return;
    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const VyroShell()));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Center(child: SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 30),
      child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 420), child: Column(
        children: [
          const SizedBox(height: 28),
          Container(width: 104, height: 104,
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: VyroColors.silver, width: 1.4),
              gradient: const LinearGradient(colors: [Color(0xFF35353A), Colors.black])),
            child: const Center(child: Text('V', style: TextStyle(fontSize: 66, fontWeight: FontWeight.w300, color: Colors.white))),
          ),
          const SizedBox(height: 12),
          const Text('VYRO', style: TextStyle(fontSize: 34, letterSpacing: 5, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          const Text('CREATE. SHARE. EXPLODE.', style: TextStyle(fontSize: 10, letterSpacing: 3, color: VyroColors.silver)),
          const SizedBox(height: 54),
          Text(createAccount ? 'Join the movement' : 'Welcome Back', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          const Text('Create. Share. Explore.', style: TextStyle(color: VyroColors.muted)),
          const SizedBox(height: 28),
          TextField(controller: email, keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(prefixIcon: Icon(Icons.mail_outline), hintText: 'Email or phone')),
          const SizedBox(height: 12),
          TextField(controller: password, obscureText: true,
            decoration: const InputDecoration(prefixIcon: Icon(Icons.lock_outline), hintText: 'Password')),
          const SizedBox(height: 20),
          SizedBox(width: double.infinity, height: 52, child: FilledButton(
            onPressed: busy ? null : continueDemo,
            child: Text(busy ? 'Please wait…' : (createAccount ? 'Create Account' : 'Sign In')),
          )),
          TextButton(onPressed: () => setState(() => createAccount = !createAccount),
            child: Text(createAccount ? 'Already have an account? Sign in' : 'Create Account')),
          const SizedBox(height: 12),
          const Text('Preview mode — authentication is connected after Supabase setup.',
            textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: VyroColors.muted)),
        ],
      )),
    ))),
  );
}
