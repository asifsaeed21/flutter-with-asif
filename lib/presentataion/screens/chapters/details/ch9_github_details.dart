import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch9GithubDetailsScreen extends StatelessWidget {
  const Ch9GithubDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Git & GitHub for Flutter Devs'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _header(text, color, Icons.hub_outlined, 'Workflows, Actions, Releases'),
          const SizedBox(height: 20),
          _card(text, color, 'Branching & Workflow', [
            'Use trunk-based or GitFlow depending on team size and cadence.',
            'Protect main via PR reviews, status checks, and required approvals.',
            'Use Conventional Commits for readable history and versioning.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'CI with GitHub Actions', [
            'Cache Flutter SDK and pub packages to speed up builds.',
            'Run format, analyze, and test on PRs; fail fast on issues.',
            'Matrix builds for Android/iOS/web when feasible.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Releases & Changelogs', [
            'Automate version bumping and changelog generation.',
            'Attach artifacts (APKs, IPA via TestFlight) to GitHub releases.',
            'Tag releases and keep a release branch for hotfixes.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Code Review & Quality', [
            'Use CODEOWNERS for module ownership.',
            'Enforce linting and tests; discuss architecture in PR descriptions.',
            'Use Draft PRs for early feedback; small PRs merge faster.',
          ]),
          const SizedBox(height: 32),
        ]),
      ),
    );
  }

  Widget _header(TextTheme text, ColorScheme color, IconData icon, String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color.primary.withOpacity(0.92), color.primaryContainer.withOpacity(0.75)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text(title, style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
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
                  Expanded(child: Text(b, style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.95)))),
                ]),
              )),
        ]),
      ),
    );
  }
}


