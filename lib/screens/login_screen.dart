import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';

// ─── Google Sign-In singleton ─────────────────────────────────────────────────
final GoogleSignIn _googleSignIn = GoogleSignIn(
  scopes: ['email', 'profile'],
);

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _isGoogleLoading = false;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  // ─── Regular login ────────────────────────────────────────────────────────
  void _navigateHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  // ─── Google Sign-In ───────────────────────────────────────────────────────
  Future<void> _signInWithGoogle() async {
    setState(() => _isGoogleLoading = true);
    try {
      // Trigger the Google authentication flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        // User cancelled the sign-in
        setState(() => _isGoogleLoading = false);
        return;
      }

      // Obtain the auth details (validates the sign-in)
      await googleUser.authentication;

      if (!mounted) return;

      // Successfully signed in — navigate to home
      _showSuccessSnack(
        'Welcome, ${googleUser.displayName ?? googleUser.email}!',
      );

      await Future.delayed(const Duration(milliseconds: 800));
      if (mounted) _navigateHome();
    } on Exception catch (e) {
      if (!mounted) return;
      setState(() => _isGoogleLoading = false);

      final msg = e.toString();
      // Surface a friendly message based on error type
      String friendly;
      if (msg.contains('network_error') || msg.contains('NETWORK_ERROR')) {
        friendly = 'No internet connection. Please try again.';
      } else if (msg.contains('sign_in_canceled') ||
          msg.contains('SIGN_IN_CANCELLED')) {
        friendly = 'Sign-in cancelled.';
      } else if (msg.contains('sign_in_failed') ||
          msg.contains('ApiException: 10')) {
        friendly =
            'Google Sign-In not configured yet.\nAdd google-services.json to android/app/';
      } else {
        friendly = 'Google Sign-In failed. Try again.';
      }
      _showErrorSnack(friendly);
    } finally {
      if (mounted) setState(() => _isGoogleLoading = false);
    }
  }

  void _showSuccessSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Row(children: [
        const Icon(Icons.check_circle_rounded, color: AppColors.dark, size: 18),
        const SizedBox(width: 8),
        Expanded(child: Text(msg)),
      ]),
      backgroundColor: AppColors.primary,
      behavior: SnackBarBehavior.floating,
    ));
  }

  void _showErrorSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Row(children: [
        const Icon(Icons.error_outline_rounded, color: AppColors.white, size: 18),
        const SizedBox(width: 8),
        Expanded(child: Text(msg)),
      ]),
      backgroundColor: AppColors.error,
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 4),
    ));
  }

  // ─── Build ────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Logo
              const Column(
                children: [
                  Text('🏍️', style: TextStyle(fontSize: 48)),
                  SizedBox(height: 8),
                  Text(
                    'SPIRO',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 6,
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'RIDE INTO THE FUTURE',
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 2,
                      color: AppColors.textGrey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              // Tab bar
              Container(
                height: 46,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: AppColors.dark,
                  unselectedLabelColor: AppColors.textGrey,
                  labelStyle: const TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 14),
                  dividerColor: Colors.transparent,
                  padding: const EdgeInsets.all(4),
                  tabs: const [Tab(text: 'Login'), Tab(text: 'Sign Up')],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 440,
                child: TabBarView(
                  controller: _tabController,
                  children: [_buildLoginForm(), _buildSignUpForm()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Login form ───────────────────────────────────────────────────────────
  Widget _buildLoginForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            hintText: 'Phone number / Email',
            prefixIcon:
                Icon(Icons.person_outline, color: AppColors.textGrey, size: 20),
          ),
        ),
        const SizedBox(height: 14),
        TextFormField(
          controller: _passwordController,
          obscureText: _obscurePassword,
          decoration: InputDecoration(
            hintText: 'Password',
            prefixIcon: const Icon(Icons.lock_outline,
                color: AppColors.textGrey, size: 20),
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppColors.textGrey,
                size: 20,
              ),
              onPressed: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {},
            child: const Text('Forgot Password?',
                style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: _navigateHome,
          child: const Text('Login'),
        ),
        const SizedBox(height: 20),
        const Row(children: [
          Expanded(child: Divider()),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text('or continue with',
                style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
          ),
          Expanded(child: Divider()),
        ]),
        const SizedBox(height: 16),
        // ── Social buttons row ──────────────────────────────────────────────
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Google
            _GoogleSignInButton(
              isLoading: _isGoogleLoading,
              onTap: _signInWithGoogle,
            ),
            const SizedBox(width: 16),
            // Facebook (placeholder)
            _socialBtn('f', const Color(0xFF4267B2)),
            const SizedBox(width: 16),
            // Apple (placeholder)
            _socialBtn('', AppColors.dark, icon: Icons.apple),
          ],
        ),
        const SizedBox(height: 20),
        Center(
          child: GestureDetector(
            onTap: () => _tabController.animateTo(1),
            child: RichText(
              text: const TextSpan(
                style: TextStyle(fontSize: 13, color: AppColors.textGrey),
                children: [
                  TextSpan(text: "Don't have an account? "),
                  TextSpan(
                      text: 'Sign Up',
                      style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ─── Sign-up form ─────────────────────────────────────────────────────────
  Widget _buildSignUpForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _nameController,
          decoration: const InputDecoration(
            hintText: 'Full Name',
            prefixIcon:
                Icon(Icons.person_outline, color: AppColors.textGrey, size: 20),
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(
            hintText: 'Phone Number',
            prefixIcon:
                Icon(Icons.phone_outlined, color: AppColors.textGrey, size: 20),
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            hintText: 'Email Address',
            prefixIcon: Icon(Icons.email_outlined,
                color: AppColors.textGrey, size: 20),
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _passwordController,
          obscureText: _obscurePassword,
          decoration: InputDecoration(
            hintText: 'Password',
            prefixIcon: const Icon(Icons.lock_outline,
                color: AppColors.textGrey, size: 20),
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppColors.textGrey,
                size: 20,
              ),
              onPressed: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          obscureText: _obscureConfirm,
          decoration: InputDecoration(
            hintText: 'Confirm Password',
            prefixIcon: const Icon(Icons.lock_outline,
                color: AppColors.textGrey, size: 20),
            suffixIcon: IconButton(
              icon: Icon(
                _obscureConfirm
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppColors.textGrey,
                size: 20,
              ),
              onPressed: () =>
                  setState(() => _obscureConfirm = !_obscureConfirm),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Sign up with Google too
        ElevatedButton(
          onPressed: _navigateHome,
          child: const Text('Create Account'),
        ),
        const SizedBox(height: 12),
        _GoogleSignInButton(
          isLoading: _isGoogleLoading,
          onTap: _signInWithGoogle,
          fullWidth: true,
        ),
      ],
    );
  }

  Widget _socialBtn(String label, Color color, {IconData? icon}) {
    return Container(
      width: 52,
      height: 48,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: icon != null
            ? Icon(icon, size: 22, color: color)
            : Text(label,
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w800, color: color)),
      ),
    );
  }
}

// ─── Reusable Google button widget ────────────────────────────────────────────
class _GoogleSignInButton extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onTap;
  final bool fullWidth;

  const _GoogleSignInButton({
    required this.isLoading,
    required this.onTap,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    if (fullWidth) {
      return GestureDetector(
        onTap: isLoading ? null : onTap,
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(10),
            color: AppColors.white,
          ),
          child: _content(full: true),
        ),
      );
    }
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        width: 52,
        height: 48,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(10),
        ),
        child: _content(full: false),
      ),
    );
  }

  Widget _content({required bool full}) {
    if (isLoading) {
      return const Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: Color(0xFFDB4437),
          ),
        ),
      );
    }
    if (full) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _googleG(),
          const SizedBox(width: 10),
          const Text(
            'Continue with Google',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 14,
              color: AppColors.textDark,
            ),
          ),
        ],
      );
    }
    return Center(child: _googleG());
  }

  // Draws the colourful Google "G" using a RichText so no asset is needed
  Widget _googleG() {
    return const Text(
      'G',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w800,
        color: Color(0xFFDB4437),
      ),
    );
  }
}
