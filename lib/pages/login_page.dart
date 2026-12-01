import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/auth_scaffold.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _user = TextEditingController();
  final _password = TextEditingController();
  bool _hidePassword = true;
  bool _remember = true;

  @override
  void dispose() {
    _user.dispose();
    _password.dispose();
    super.dispose();
  }

  void _login() {
    // UI only — credentials are not checked against any backend.
    if (!_formKey.currentState!.validate()) return;
    final raw = _user.text.trim().split('@').first;
    final name = raw.isEmpty ? 'Guest' : raw[0].toUpperCase() + raw.substring(1);
    Navigator.pushReplacementNamed(context, '/dashboard', arguments: name);
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      image: 'assets/images/banner_fuji.png',
      kanji: 'おかえりなさい',
      kanjiMeaning: 'Okaeri nasai — welcome back',
      title: 'Welcome Back',
      subtitle: 'Log in to continue your stay at Sakura Ryokan.',
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _user,
              decoration: const InputDecoration(
                labelText: 'Email or Username',
                hintText: 'you@example.com',
                prefixIcon: Icon(Icons.alternate_email),
              ),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter your email or username' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _password,
              obscureText: _hidePassword,
              decoration: InputDecoration(
                labelText: 'Password',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  icon: Icon(_hidePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                  onPressed: () => setState(() => _hidePassword = !_hidePassword),
                ),
              ),
              validator: (v) => (v == null || v.isEmpty) ? 'Enter your password' : null,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Checkbox(value: _remember, onChanged: (v) => setState(() => _remember = v ?? false)),
                const Text('Remember me', style: TextStyle(color: AppColors.muted, fontSize: 13)),
                const Spacer(),
                TextButton(onPressed: () {}, child: const Text('Forgot password?')),
              ],
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: _login,
              icon: const Icon(Icons.login),
              label: const Text('LOG IN'),
            ),
            const SizedBox(height: 22),
            const SocialRow(label: 'or continue with'),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have an account?", style: TextStyle(color: AppColors.muted)),
                TextButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, '/signup'),
                  child: const Text('Sign Up'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
