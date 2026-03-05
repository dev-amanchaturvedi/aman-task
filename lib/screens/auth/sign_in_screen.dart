import 'package:aman_task/core/constants/app_colors.dart';
import 'package:aman_task/navigation/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _emailCtrl = TextEditingController(text: 'alissonbecker@gmail.com');
  final _passCtrl = TextEditingController(text: '••••••••');
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _AuthHeader(
            title: 'Hello Again!',
            subtitle: 'Welcome Back You\'ve Been\nMissed!',
            subtitleColor: AppColors.primary,
            onBack: () => context.go(AppRoutes.onboarding),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _FieldLabel('Email Address'),
                  const SizedBox(height: 7),
                  _InputField(controller: _emailCtrl),
                  const SizedBox(height: 16),
                  _FieldLabel('Password'),
                  const SizedBox(height: 7),
                  _InputField(
                    controller: _passCtrl,
                    obscure: _obscure,
                    trailing: _EyeIcon(
                      obscure: _obscure,
                      onTap: () => setState(() => _obscure = !_obscure),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'Recovery Password',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.textLight,
                      ),
                    ),
                  ),
                  const SizedBox(height: 26),
                  _PrimaryBtn(
                    label: 'Sign In',
                    onTap: () => context.go(AppRoutes.main),
                  ),
                  const SizedBox(height: 12),
                  _GoogleBtn(onTap: () => context.go(AppRoutes.main)),
                  const SizedBox(height: 26),
                  Center(
                    child: _FooterLink(
                      prefix: "Don't Have An Account?  ",
                      action: 'Sign Up For Free',
                      onTap: () => context.go(AppRoutes.signUp),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameCtrl = TextEditingController(text: 'Allisson Becker');
  final _emailCtrl = TextEditingController(text: 'alissonbecker@gmail.com');
  final _passCtrl = TextEditingController(text: '••••••••');
  bool _obscure = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _AuthHeader(
            title: 'Create Account',
            subtitle: "Let's Create Account Together",
            subtitleColor: AppColors.textMedium,
            onBack: () => context.go(AppRoutes.signIn),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _FieldLabel('Your Name'),
                  const SizedBox(height: 7),
                  _InputField(controller: _nameCtrl),
                  const SizedBox(height: 16),
                  _FieldLabel('Email Address'),
                  const SizedBox(height: 7),
                  _InputField(
                    controller: _emailCtrl,
                    keyboard: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  _FieldLabel('Password'),
                  const SizedBox(height: 7),
                  _InputField(
                    controller: _passCtrl,
                    obscure: _obscure,
                    trailing: _EyeIcon(
                      obscure: _obscure,
                      onTap: () => setState(() => _obscure = !_obscure),
                    ),
                  ),
                  const SizedBox(height: 28),
                  _PrimaryBtn(
                    label: 'Sign Up',
                    onTap: () => context.go(AppRoutes.main),
                  ),
                  const SizedBox(height: 12),
                  _GoogleBtn(onTap: () => context.go(AppRoutes.main)),
                  const SizedBox(height: 26),
                  Center(
                    child: _FooterLink(
                      prefix: 'Already Have An Account?  ',
                      action: 'Sign in',
                      onTap: () => context.go(AppRoutes.signIn),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color subtitleColor;
  final VoidCallback onBack;

  const _AuthHeader({
    required this.title,
    required this.subtitle,
    required this.subtitleColor,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(color: Color(0xFFCBEBE9)),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: onBack,
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.85),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.07),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 15,
                    color: Color(0xFF1A2A2A),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              Center(
                child: Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF1A2A2A),
                  ),
                ),
              ),
              const SizedBox(height: 5),

              Center(
                child: Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: Colors.black.withValues(alpha: 0.85),
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: const Color(0xFF1A2A2A),
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final bool obscure;
  final TextInputType? keyboard;
  final Widget? trailing;

  const _InputField({
    required this.controller,
    this.obscure = false,
    this.keyboard,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFDDDDDD), width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              obscureText: obscure,
              keyboardType: keyboard,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: const Color(0xFF1A2A2A),
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 13,
                ),
                hintStyle: GoogleFonts.poppins(
                  fontSize: 14,
                  color: AppColors.textLight,
                ),
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class _EyeIcon extends StatelessWidget {
  final bool obscure;
  final VoidCallback onTap;
  const _EyeIcon({required this.obscure, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Icon(
          obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          size: 20,
          color: AppColors.textLight,
        ),
      ),
    );
  }
}

class _PrimaryBtn extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _PrimaryBtn({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class _GoogleBtn extends StatelessWidget {
  final VoidCallback onTap;
  const _GoogleBtn({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          side: const BorderSide(color: Color(0xFFDDDDDD), width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon(Icons.g, color: AppColors.primary),
            // const SizedBox(width: 10),
            Text(
              'Sign in with google',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF1A2A2A),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String prefix;
  final String action;
  final VoidCallback onTap;
  const _FooterLink({
    required this.prefix,
    required this.action,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textMedium),
        children: [
          TextSpan(text: prefix),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: GestureDetector(
              onTap: onTap,
              child: Text(
                action,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
