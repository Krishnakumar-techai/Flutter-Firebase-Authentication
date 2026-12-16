import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../widgets/auth_button.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _auth = AuthService();
  bool _loading = false;
  bool _emailSent = false;
  String? _error;

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Email is required';
    if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  Future<void> _sendResetLink() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() { _loading = true; _error = null; });
    try {
      await _auth.sendPasswordReset(_email.text);
      if (mounted) setState(() => _emailSent = true);
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        setState(() => _error = e.code == 'invalid-email'
            ? 'Enter a valid email address'
            : 'Could not send the reset email. Please try again.');
      }
    } catch (_) {
      if (mounted) setState(() => _error = 'Something went wrong. Please try again.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Forgot Password')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: _emailSent
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.mark_email_read_outlined, size: 72, color: Colors.green),
                      const SizedBox(height: 20),
                      const Text('Check your email',
                        style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Text('If an account exists for ${_email.text.trim()}, a password reset link has been sent. Check your inbox and spam folder.',
                        textAlign: TextAlign.center),
                      const SizedBox(height: 24),
                      AuthButton(label: 'BACK TO LOGIN', onPressed: () => Navigator.of(context).pop()),
                    ],
                  )
                : Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.lock_reset, size: 66, color: Colors.indigo),
                        const SizedBox(height: 20),
                        const Text('Reset Your Password',
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 24),
                        TextFormField(
                          controller: _email,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(labelText: 'Email Address', prefixIcon: Icon(Icons.email_outlined)),
                          validator: _validateEmail,
                        ),
                        if (_error != null) ...[
                          const SizedBox(height: 10),
                          Align(alignment: Alignment.centerLeft,
                            child: Text(_error!, style: const TextStyle(color: Colors.red))),
                        ],
                        const SizedBox(height: 22),
                        AuthButton(label: 'SEND RESET LINK', loading: _loading, onPressed: _sendResetLink),
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
