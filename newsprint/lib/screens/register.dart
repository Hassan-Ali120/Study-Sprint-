import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../services/firebase_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  // Custom Registration Fields
  final _phoneCtrl = TextEditingController();
  final _studentIdCtrl = TextEditingController();
  final _programCtrl = TextEditingController();

  String _selectedSemester = 'Semester 5';
  final List<String> _semesters = [
    'Semester 1',
    'Semester 2',
    'Semester 3',
    'Semester 4',
    'Semester 5',
    'Semester 6',
    'Semester 7',
    'Semester 8',
  ];

  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    _phoneCtrl.dispose();
    _studentIdCtrl.dispose();
    _programCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      await FirebaseService.instance.signUp(
        name: _nameCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        password: _passwordCtrl.text,
        semester: _selectedSemester,
        phoneNumber: _phoneCtrl.text.trim(),
        studentId: _studentIdCtrl.text.trim(),
        program: _programCtrl.text.trim(),
      );

      // Sign out immediately so user signs in fresh
      await FirebaseService.instance.signOut();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Account created successfully. Please sign in.'),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_friendlyError(e)),
          backgroundColor: AppTheme.urgent,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  String _friendlyError(Object e) {
    final msg = e.toString();
    if (msg.contains('email-already-in-use')) {
      return 'That email is already registered.';
    }
    if (msg.contains('weak-password')) {
      return 'Please choose a stronger password.';
    }
    if (msg.contains('invalid-email')) {
      return 'That email address looks invalid.';
    }
    return 'Something went wrong. Please try again.';
  }

  @override
  Widget build(BuildContext context) {
    // Making background and border accents slightly darker for better text contrast

    final darkerBorder = AppTheme.borderGrey;
    const darkerTextDark = AppTheme.darkBg;
    final darkerTextMuted = AppTheme.textMuted;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            // Increased page padding for a cleaner layout
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                //═══════════════════════════════════════════════
                // Header
                //═══════════════════════════════════════════════
                Container(
                  margin: const EdgeInsets.only(bottom: 32),
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 36),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppTheme.darkCard, AppTheme.darkBg],
                    ),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primary,
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Back Button
                      Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              onPressed: () => Navigator.of(context).maybePop(),
                              icon: const Icon(
                                Icons.arrow_back_rounded,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Logo
                      Container(
                        width: 84,
                        height: 84,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white70, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black,
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.school_rounded,
                          color: AppTheme.primary,
                          size: 42,
                        ),
                      ),

                      const SizedBox(height: 24),

                      const Text(
                        "Create Account",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          letterSpacing: .5,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "Join StudySprint and start building\nbetter study habits.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),

                _label('Full name', darkerTextMuted),
                _field(
                  controller: _nameCtrl,
                  hint: 'Ali Khan',
                  icon: Icons.person_outline,

                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Please enter your name'
                      : null,
                ),
                const SizedBox(
                  height: 22,
                ), // Balanced structural margins between form items
                // -- Email Field --
                _label('Email address', darkerTextMuted),
                _field(
                  controller: _emailCtrl,
                  hint: 'ali@email.com',
                  icon: Icons.email_outlined,

                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!RegExp(
                      r'^[\w\.\-]+@[\w\-]+\.[\w\.\-]+$',
                    ).hasMatch(v.trim())) {
                      return 'Enter a valid email address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 22),

                // -- Student ID Field --
                _label('Student ID', darkerTextMuted),
                _field(
                  controller: _studentIdCtrl,
                  hint: 'FA21-BCS-000',
                  icon: Icons.badge_outlined,

                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Please enter your Student ID'
                      : null,
                ),
                const SizedBox(height: 22),

                // -- Phone Number Field --
                _label('Phone Number', darkerTextMuted),
                _field(
                  controller: _phoneCtrl,
                  hint: '03001234567',
                  icon: Icons.phone_outlined,

                  keyboardType: TextInputType.phone,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Please enter your phone number'
                      : null,
                ),
                const SizedBox(height: 22),

                // -- Program Field --
                _label('Degree Program', darkerTextMuted),
                _field(
                  controller: _programCtrl,
                  hint: 'BS Software Engineering',
                  icon: Icons.book_outlined,

                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Please enter your degree program'
                      : null,
                ),
                const SizedBox(height: 22),

                // -- Password Field --
                _label('Password', darkerTextMuted),
                _field(
                  controller: _passwordCtrl,
                  hint: '********',
                  icon: _obscurePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,

                  obscureText: _obscurePassword,
                  onIconTap: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                  validator: (v) {
                    if (v == null || v.isEmpty) {
                      return 'Please enter a password';
                    }
                    if (v.length < 6) return 'At least 6 characters';
                    return null;
                  },
                ),
                const SizedBox(height: 22),

                // -- Confirm Password Field --
                _label('Confirm password', darkerTextMuted),
                _field(
                  controller: _confirmCtrl,
                  hint: '********',
                  icon: _obscureConfirm
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,

                  obscureText: _obscureConfirm,
                  onIconTap: () =>
                      setState(() => _obscureConfirm = !_obscureConfirm),
                  validator: (v) {
                    if (v != _passwordCtrl.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 22),

                // -- Semester Selection --
                _label('Your semester', darkerTextMuted),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ), // Adjusted inner padding
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: darkerBorder, width: 1.5),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedSemester,
                      isExpanded: true,
                      icon: Icon(
                        Icons.keyboard_arrow_down,
                        color: darkerTextMuted,
                      ),
                      style: const TextStyle(
                        color: darkerTextDark,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                      items: _semesters
                          .map(
                            (s) => DropdownMenuItem(value: s, child: Text(s)),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _selectedSemester = v!),
                    ),
                  ),
                ),
                const SizedBox(height: 38),

                // -- Create Button --
                SizedBox(
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.4,
                            ),
                          )
                        : const Text(
                            'Create account',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 26),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account? ',
                      style: TextStyle(color: darkerTextMuted, fontSize: 14),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.of(context).maybePop(),
                      child: const Text(
                        'Sign in',
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String text, Color color) => Padding(
    padding: const EdgeInsets.only(bottom: 8, left: 4),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
    ),
  );

  Widget _field({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscureText = false,
    VoidCallback? onIconTap,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
  color: const Color(0xFF666666),
  width: 1,
),
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        validator: validator,
        style: const TextStyle(
  color: Colors.black87,
  fontSize: 16,
),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
  color: Colors.grey,
  fontSize: 16,
),
          border: InputBorder.none,
          errorBorder: InputBorder.none,
          focusedErrorBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
  horizontal: 16,
  vertical: 20,
),
          suffixIcon: GestureDetector(
            onTap: onIconTap,
            child: Icon(
              icon,
              color: Colors.grey.shade700,
            ),
          ),
        ),
      ),
    );
  }
}
