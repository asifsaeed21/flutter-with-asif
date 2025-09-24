import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:go_router/go_router.dart';

class OfficialLinksScreen extends StatelessWidget {
  const OfficialLinksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    final items = _officialItems();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Official Links'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              context.pop();
            } else {
              context.go('/resources');
            }
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 700;
            final crossAxisCount = isWide ? 3 : 1;
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: isWide ? 1.6 : 2.6,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return _LinkCard(
                  title: item.title,
                  description: item.subtitle,
                  onTap: () => _openExternal(item.url, context),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Future<void> _openExternal(String url, BuildContext context) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open link')),
        );
      }
    }
  }

  List<_OfficialItem> _officialItems() {
    return [
      _OfficialItem(
        title: 'Android Studio',
        subtitle: 'Download the official Android IDE',
        url: 'https://developer.android.com/studio',
      ),
      _OfficialItem(
        title: 'VS Code',
        subtitle: 'Lightweight code editor by Microsoft',
        url: 'https://code.visualstudio.com/download',
      ),
      _OfficialItem(
        title: 'Install Flutter',
        subtitle: 'Official Flutter setup guide',
        url: 'https://docs.flutter.dev/get-started/install',
      ),
      _OfficialItem(
        title: 'Get Dart SDK',
        subtitle: 'Install the Dart SDK',
        url: 'https://dart.dev/get-dart',
      ),
      _OfficialItem(
        title: 'pub.dev',
        subtitle: 'Packages for Flutter and Dart',
        url: 'https://pub.dev/',
      ),
      _OfficialItem(
        title: 'DartPad',
        subtitle: 'Online Dart & Flutter playground',
        url: 'https://dartpad.dev/',
      ),
      _OfficialItem(
        title: 'Postman',
        subtitle: 'API testing platform',
        url: 'https://www.postman.com/',
      ),
      _OfficialItem(
        title: 'App Icon Generator',
        subtitle: 'Create icons for all sizes',
        url: 'https://www.appicon.co/',
      ),
      _OfficialItem(
        title: 'Firebase',
        subtitle: 'Backends for mobile & web apps',
        url: 'https://firebase.google.com/?gclsrc=aw.ds&gad_source=1&gad_campaignid=20100026061&gbraid=0AAAAADpUDOiw7O7-YbQvZge4bVqegvbFR&gclid=CjwKCAjwq9rFBhAIEiwAGVAZP9KbKqhFuy9k5LN9N7QSFtWO4ht9KGYuII5zJwqVJuugY2uBcy4v1RoCH2gQAvD_BwE',
      ),
      _OfficialItem(
        title: 'JSON to Dart',
        subtitle: 'Convert JSON to Dart classes',
        url: 'https://javiercbk.github.io/json_to_dart/',
      ),
      _OfficialItem(
        title: 'ReqRes',
        subtitle: 'Simple REST API for testing',
        url: 'https://reqres.in/',
      ),
      _OfficialItem(
        title: 'Geoapify',
        subtitle: 'Free maps & geocoding APIs',
        url: 'https://www.geoapify.com/',
      ),
      _OfficialItem(
        title: 'Google Maps Console',
        subtitle: 'Official Google Maps APIs Console',
        url: 'https://console.cloud.google.com/google/maps-apis/overview?pli=1',
      ),
      _OfficialItem(
        title: 'Node.js',
        subtitle: 'Install Node.js',
        url: 'https://nodejs.org/',
      ),
    ];
  }
}

class _OfficialItem {
  final String title;
  final String subtitle;
  final String url;

  _OfficialItem({
    required this.title,
    required this.subtitle,
    required this.url,
  });
}

class _LinkCard extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onTap;

  const _LinkCard({
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Card(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [
                color.primary.withOpacity(0.08),
                color.secondary.withOpacity(0.06),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: color.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.link_outlined, color: color.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: text.bodySmall?.copyWith(
                        color: color.onSurfaceVariant,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}


