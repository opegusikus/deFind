import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../services/auth_service.dart';
import '../services/user_preferences.dart';
import 'home_screen.dart';
import 'onboarding_screen.dart';

enum _Mode { signIn, signUp, resetPassword }

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  _Mode _mode = _Mode.signIn;
  bool _loading = false;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  String? _error;
  String? _successMessage;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _setMode(_Mode mode) {
    setState(() {
      _mode = mode;
      _error = null;
      _successMessage = null;
    });
  }

  String _authError(FirebaseAuthException e) {
    final l10n = context.l10n;
    return switch (e.code) {
      'user-not-found' => l10n.authErrorUserNotFound,
      'wrong-password' => l10n.authErrorWrongPassword,
      'invalid-credential' => l10n.authErrorInvalidCredential,
      'email-already-in-use' => l10n.authErrorEmailAlreadyInUse,
      'weak-password' => l10n.authErrorWeakPassword,
      'invalid-email' => l10n.authErrorInvalidEmail,
      'too-many-requests' => l10n.authErrorTooManyRequests,
      'network-request-failed' => l10n.authErrorNetworkFailed,
      _ => l10n.authErrorUnknown,
    };
  }

  Future<void> _navigateAfterSignIn() async {
    final onboardingDone = await UserPreferences.isOnboardingComplete();
    final termsAccepted = await UserPreferences.isTermsAccepted();
    if (!mounted) return;
    final Widget next;
    if (!onboardingDone) {
      next = OnboardingScreen(skipTerms: termsAccepted);
    } else if (!termsAccepted) {
      next = const OnboardingScreen(termsOnly: true);
    } else {
      next = const HomeScreen();
    }
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => next));
  }

  Future<void> _submitEmail() async {
    final l10n = context.l10n;
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      setState(() => _error = l10n.signInFillAllFields);
      return;
    }
    if (_mode == _Mode.signUp) {
      if (_confirmController.text != password) {
        setState(() => _error = l10n.signInPasswordsDoNotMatch);
        return;
      }
      if (password.length < 6) {
        setState(() => _error = l10n.signInPasswordTooShort);
        return;
      }
    }

    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final User? user;
      if (_mode == _Mode.signIn) {
        user = await AuthService.signInWithEmail(email, password);
      } else {
        user = await AuthService.signUpWithEmail(email, password);
      }
      if (user == null || !mounted) return;
      await _navigateAfterSignIn();
    } on FirebaseAuthException catch (e) {
      setState(() {
        _loading = false;
        _error = _authError(e);
      });
    } catch (_) {
      setState(() {
        _loading = false;
        _error = context.l10n.signInSomethingWentWrong;
      });
    }
  }

  Future<void> _submitReset() async {
    final l10n = context.l10n;
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      setState(() => _error = l10n.signInEnterEmail);
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
      _successMessage = null;
    });
    try {
      await AuthService.sendPasswordReset(email);
      setState(() {
        _loading = false;
        _successMessage = context.l10n.signInResetSent;
      });
    } on FirebaseAuthException catch (e) {
      setState(() {
        _loading = false;
        _error = _authError(e);
      });
    } catch (_) {
      setState(() {
        _loading = false;
        _error = context.l10n.signInSomethingWentWrong;
      });
    }
  }

  Future<void> _signInWithGoogle() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final user = await AuthService.signInWithGoogle();
      if (user == null) {
        setState(() => _loading = false);
        return;
      }
      if (!mounted) return;
      await _navigateAfterSignIn();
    } on FirebaseAuthException catch (e) {
      setState(() {
        _loading = false;
        _error = _authError(e);
      });
    } catch (_) {
      setState(() {
        _loading = false;
        _error = context.l10n.signInGoogleFailed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 48),
              Text(
                'de',
                style: TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.w800,
                  color: colorScheme.primary,
                  height: 1,
                ),
              ),
              Text(
                'Find',
                style: TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.w800,
                  color: colorScheme.onSurface,
                  height: 1,
                ),
              ),
              const SizedBox(height: 40),
              if (_mode != _Mode.resetPassword) ...[
                _buildEmailField(l10n),
                const SizedBox(height: 12),
                _buildPasswordField(l10n),
                if (_mode == _Mode.signUp) ...[
                  const SizedBox(height: 12),
                  _buildConfirmField(l10n),
                ],
                if (_mode == _Mode.signIn) ...[
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed:
                          _loading ? null : () => _setMode(_Mode.resetPassword),
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(l10n.signInForgotPassword),
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                _buildFeedback(colorScheme),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _loading ? null : _submitEmail,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      textStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    child: _loading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            _mode == _Mode.signIn ? l10n.signInButton : l10n.signUpButton,
                          ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        l10n.signInOr,
                        style: TextStyle(color: colorScheme.onSurfaceVariant),
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _loading ? null : _signInWithGoogle,
                    icon: const Icon(Icons.login, size: 20),
                    label: Text(l10n.signInWithGoogle),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Center(
                  child: TextButton(
                    onPressed: _loading
                        ? null
                        : () => _setMode(
                              _mode == _Mode.signIn
                                  ? _Mode.signUp
                                  : _Mode.signIn,
                            ),
                    child: Text(
                      _mode == _Mode.signIn
                          ? l10n.signInNoAccount
                          : l10n.signInHaveAccount,
                    ),
                  ),
                ),
              ] else ...[
                Text(
                  l10n.signInResetPrompt,
                  style: TextStyle(
                    fontSize: 15,
                    color: colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                _buildEmailField(l10n),
                const SizedBox(height: 20),
                _buildFeedback(colorScheme),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _loading ? null : _submitReset,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      textStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    child: _loading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(l10n.signInSendResetLink),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: TextButton.icon(
                    onPressed: _loading ? null : () => _setMode(_Mode.signIn),
                    icon: const Icon(Icons.arrow_back, size: 16),
                    label: Text(l10n.signInBackToSignIn),
                  ),
                ),
              ],
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmailField(AppLocalizations l10n) {
    return TextField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      autocorrect: false,
      decoration: InputDecoration(
        labelText: l10n.signInEmailLabel,
        prefixIcon: const Icon(Icons.email_outlined),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildPasswordField(AppLocalizations l10n) {
    return TextField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      textInputAction: _mode == _Mode.signUp
          ? TextInputAction.next
          : TextInputAction.done,
      onSubmitted: _mode == _Mode.signIn ? (_) => _submitEmail() : null,
      decoration: InputDecoration(
        labelText: l10n.signInPasswordLabel,
        prefixIcon: const Icon(Icons.lock_outlined),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          ),
          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
        ),
      ),
    );
  }

  Widget _buildConfirmField(AppLocalizations l10n) {
    return TextField(
      controller: _confirmController,
      obscureText: _obscureConfirm,
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => _submitEmail(),
      decoration: InputDecoration(
        labelText: l10n.signInConfirmPasswordLabel,
        prefixIcon: const Icon(Icons.lock_outlined),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        suffixIcon: IconButton(
          icon: Icon(
            _obscureConfirm ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          ),
          onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
        ),
      ),
    );
  }

  Widget _buildFeedback(ColorScheme colorScheme) {
    if (_error != null) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          _error!,
          style: TextStyle(color: colorScheme.error, fontSize: 14),
        ),
      );
    }
    if (_successMessage != null) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          _successMessage!,
          style: TextStyle(color: Colors.green[700], fontSize: 14),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
