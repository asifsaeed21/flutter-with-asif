import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch8AuthDetailsScreen extends StatelessWidget {
  const Ch8AuthDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Firebase Authentication'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _header(text, color),
          const SizedBox(height: 20),
          _card(text, color, 'Providers', [
            'Email/Password: simplest, requires validation and password reset.',
            'Google/Apple: use federated identity with platform-specific setup.',
            'Phone: OTP-based, requires reCAPTCHA on web.',
            'Anonymous: good for guest flows and progressive profiling.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Create user & sign-in (email/password)', '''
final userCred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
  email: email,
  password: password,
);
// Later sign in
await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Password reset & verification', [
            'Send password reset email and handle deep link.',
            'Send email verification right after signup.',
            'Require verified email for certain operations.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Password reset & email verification', '''
await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
final user = FirebaseAuth.instance.currentUser;
if (user != null && !user.emailVerified) {
  await user.sendEmailVerification();
}
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Persistence & session', [
            'Auth state stream: FirebaseAuth.instance.authStateChanges().',
            'Persistence: set via setPersistence on web; mobile persists by default.',
            'Linking: linkWithCredential to merge multiple providers to one user.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Listen to auth changes', '''
FirebaseAuth.instance.authStateChanges().listen((user) {
  if (user == null) {
    // signed out
  } else {
    // signed in
  }
});
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Linking providers & reauthentication', [
            'Use linkWithCredential to attach Google/Apple to email account.',
            'Use reauthenticateWithCredential before sensitive updates.',
            'Handle account-exists-with-different-credential errors.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Link Google to existing account', '''
final user = FirebaseAuth.instance.currentUser!;
final googleUser = await GoogleSignIn().signIn();
final googleAuth = await googleUser!.authentication;
final cred = GoogleAuthProvider.credential(
  accessToken: googleAuth.accessToken,
  idToken: googleAuth.idToken,
);
await user.linkWithCredential(cred);
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Phone auth & MFA', [
            'Phone auth needs proper testing via emulator or real devices.',
            'Multi-factor auth (MFA) adds SMS/Authenticator as second factor.',
            'Store MFA enrollment state server-side for critical roles.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Phone auth basic flow', '''
await FirebaseAuth.instance.verifyPhoneNumber(
  phoneNumber: '+15555555555',
  verificationCompleted: (credential) async {
    await FirebaseAuth.instance.signInWithCredential(credential);
  },
  verificationFailed: (e) {},
  codeSent: (verificationId, resendToken) async {
    // Get SMS code from user input
    final smsCode = '123456';
    final cred = PhoneAuthProvider.credential(verificationId: verificationId, smsCode: smsCode);
    await FirebaseAuth.instance.signInWithCredential(cred);
  },
  codeAutoRetrievalTimeout: (verificationId) {},
);
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Security & best practices', [
            'Use flutter_secure_storage for tokens on Android/iOS when needed.',
            'Protect API-keys with rules; do not hardcode secrets in client apps.',
            'Use reauthentication before sensitive operations (update email/password).',
            'Use custom claims for roles; verify on backend and enforce in rules.',
          ]),
          const SizedBox(height: 12),
          _example(text, color, 'Reauthentication before sensitive update', '''
final user = FirebaseAuth.instance.currentUser!;
final cred = EmailAuthProvider.credential(email: user.email!, password: currentPassword);
await user.reauthenticateWithCredential(cred);
await user.updatePassword(newPassword);
'''),
          const SizedBox(height: 12),
          _card(text, color, 'Emulator & testing', [
            'Use Auth emulator for local development with test users.',
            'Seed users via REST or Admin SDK, disable email actions when local.',
            'Write integration tests that mock/point to emulator.',
          ]),
          const SizedBox(height: 32),
        ]),
      ),
    );
  }

  Widget _header(TextTheme text, ColorScheme color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color.primary.withOpacity(0.92), color.primaryContainer.withOpacity(0.75)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.vpn_key, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text('Authentication Flows', style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _card(TextTheme text, ColorScheme color, String title, List<String> bullets) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: color.primary)),
          const SizedBox(height: 8),
          ...bullets.map((b) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.check_circle, color: color.primary, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(b, style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.95))))
                ]),
              )),
        ]),
      ),
    );
  }

  Widget _example(TextTheme text, ColorScheme color, String title, String code) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: color.primary)),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: color.outline.withOpacity(0.3)),
            ),
            child: SelectableText(code, style: text.bodySmall?.copyWith(fontFamily: 'monospace', color: color.onSurface)),
          ),
        ]),
      ),
    );
  }
}


