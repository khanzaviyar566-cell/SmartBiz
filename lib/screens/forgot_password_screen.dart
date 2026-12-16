
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final String initialEmail;

  const ForgotPasswordScreen({
    super.key,
    this.initialEmail = '',
  });

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  static const Color purple = Color(0xFF6C3CE9);
  static const int cooldownSeconds = 60;

  final formKey = GlobalKey<FormState>();
  late final TextEditingController emailController;

  bool isLoading = false;
  bool emailSent = false;
  String sentEmail = '';
  int cooldown = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    emailController =
        TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    timer?.cancel();
    emailController.dispose();
    super.dispose();
  }

  void startCooldown() {
    timer?.cancel();

    setState(() => cooldown = cooldownSeconds);

    timer = Timer.periodic(
      const Duration(seconds: 1),
          (t) {
        if (!mounted) {
          t.cancel();
          return;
        }

        setState(() => cooldown--);

        if (cooldown <= 0) {
          t.cancel();
        }
      },
    );
  }

  String errorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'Please enter a valid email address.';

      case 'user-not-found':
        return 'This email is not registered. Please enter a registered email address.';

      case 'network-request-failed':
        return 'Please check your internet connection.';

      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';

      case 'operation-not-allowed':
        return 'Password reset is currently unavailable.';

      default:
        return 'Unable to send reset email. Please try again.';
    }
  }

  Future<void> sendResetLink({bool isResend = false}) async {
    if (isLoading) return;

    if (isResend) {
      if (cooldown > 0) return;
    } else {
      if (!formKey.currentState!.validate()) return;
    }

    final email =
    isResend ? sentEmail : emailController.text.trim();

    setState(() => isLoading = true);

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: email,
      );

      if (!mounted) return;

      setState(() {
        emailSent = true;
        sentEmail = email;
      });

      startCooldown();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Password reset link has been sent to your email.',
          ),
          backgroundColor: Colors.green,
        ),
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage(e)),
          backgroundColor: Colors.red,
        ),
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Something went wrong. Please try again.',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FF),
      appBar: AppBar(
        title: const Text('Forgot Password'),
        backgroundColor: purple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: emailSent
                ? buildSuccessView()
                : buildFormView(),
          ),
        ),
      ),
    );
  }

  Widget buildFormView() {
    return Form(
      key: formKey,
      child: Column(
        key: const ValueKey('form'),
        children: [
          const Icon(
            Icons.lock_reset,
            size: 85,
            color: purple,
          ),
          const SizedBox(height: 15),
          const Text(
            'Reset Your Password',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Enter the email address linked to your account. '
                'We will send you a link to reset your password.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.black54,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 28),
          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            enabled: !isLoading,
            onFieldSubmitted: (_) => sendResetLink(),
            decoration: const InputDecoration(
              labelText: 'Email Address',
              prefixIcon: Icon(Icons.email_outlined),
              border: OutlineInputBorder(),
              filled: true,
              fillColor: Colors.white,
            ),
            validator: (value) {
              final email = value?.trim() ?? '';

              if (email.isEmpty) {
                return 'Please enter your email address.';
              }

              if (!RegExp(
                r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
              ).hasMatch(email)) {
                return 'Please enter a valid email address.';
              }

              return null;
            },
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed:
              isLoading ? null : () => sendResetLink(),
              style: ElevatedButton.styleFrom(
                backgroundColor: purple,
                foregroundColor: Colors.white,
              ),
              child: isLoading
                  ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.5,
                ),
              )
                  : const Text(
                'Send Reset Link',
                style: TextStyle(fontSize: 17),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: isLoading
                ? null
                : () => Navigator.pop(context),
            child: const Text('Back to Login'),
          ),
        ],
      ),
    );
  }

  Widget buildSuccessView() {
    return Column(
      key: const ValueKey('success'),
      children: [
        const Icon(
          Icons.mark_email_read_outlined,
          size: 85,
          color: purple,
        ),
        const SizedBox(height: 15),
        const Text(
          'Check Your Email',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Password reset link has been sent to your email:\n\n'
              '$sentEmail',
          textAlign: TextAlign.center,
          style: const TextStyle(height: 1.5),
        ),
        const SizedBox(height: 14),
        const Text(
          "Can't find it? Check your spam or junk folder.",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.black54),
        ),
        const SizedBox(height: 28),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: purple,
              foregroundColor: Colors.white,
            ),
            child: const Text(
              'Back to Login',
              style: TextStyle(fontSize: 17),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: OutlinedButton(
            onPressed: (cooldown > 0 || isLoading)
                ? null
                : () => sendResetLink(isResend: true),
            style: OutlinedButton.styleFrom(
              foregroundColor: purple,
              side: BorderSide(
                color: (cooldown > 0 || isLoading)
                    ? Colors.grey
                    : purple,
              ),
            ),
            child: isLoading
                ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
              ),
            )
                : Text(
              cooldown > 0
                  ? 'Resend link in ${cooldown}s'
                  : 'Resend Link',
            ),
          ),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: isLoading
              ? null
              : () {
            timer?.cancel();
            setState(() {
              emailSent = false;
              cooldown = 0;
              sentEmail = '';
            });
          },
          child: const Text('Use a different email'),
        ),
      ],
    );
  }
}
