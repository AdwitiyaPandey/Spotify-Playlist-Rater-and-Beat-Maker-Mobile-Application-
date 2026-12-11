import 'package:flutter/material.dart';

import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  late final String _demoUsername;
  late final String _demoPassword;

  @override
  void initState() {
    super.initState();
    _demoUsername = 'Adwi';
    _demoPassword = '123456';
    _emailController.text = _demoUsername;
    _passwordController.text = _demoPassword;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showUnavailableMessage(String action) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$action is not connected yet.')));
  }

  void _signIn() {
    if (_emailController.text.trim().isEmpty ||
        _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter your email and password.')),
      );
      return;
    }
    if (_emailController.text.trim().toLowerCase() !=
            _demoUsername.toLowerCase() ||
        _passwordController.text != _demoPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Use the demo username and password shown.')),
      );
      return;
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const _DemoDashboardPage()),
    );
  }

  void _openSignup() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SignupPage(onSignIn: () => Navigator.of(context).pop()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 48),
            const Text(
              'Loopxora',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Demo username: $_demoUsername\nDemo password: $_demoPassword',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email or username',
                filled: true,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                filled: true,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _signIn,
              child: const Text('Sign In'),
            ),
            TextButton(
              onPressed: () => _showUnavailableMessage('Spotify login'),
              child: const Text('Login with Spotify'),
            ),
            TextButton(
              onPressed: _openSignup,
              child: const Text('Create an account'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DemoDashboardPage extends StatelessWidget {
  const _DemoDashboardPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Loopxora Dashboard'),
        backgroundColor: Colors.black,
      ),
      body: const Center(
        child: Text(
          'Welcome to Loopxora!',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}
