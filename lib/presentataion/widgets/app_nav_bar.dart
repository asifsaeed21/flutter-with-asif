import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppNavBar extends StatelessWidget {
  final String currentLocation;
  const AppNavBar({super.key, required this.currentLocation});

  bool _isSelected(String pattern) => currentLocation.startsWith(pattern);

  Widget _item(BuildContext context, {required IconData icon, required String label, required String route, required bool selected}) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final iconColor = selected ? color.primary : color.onSurfaceVariant;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => context.go(route),
      child: Container(
        width: 80,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: iconColor, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: text.labelSmall?.copyWith(
                color: iconColor,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                fontSize: 10,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openCenterSheet(BuildContext context) async {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    await showModalBottomSheet(
      context: context,
      useSafeArea: true,
      backgroundColor: color.surface,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (ctx) {
        Widget action({required IconData icon, required String label, required VoidCallback onTap}) {
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: color.primary.withOpacity(0.12),
              child: Icon(icon, color: color.primary),
            ),
            title: Text(label, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
            onTap: () {
              Navigator.of(ctx).pop();
              onTap();
            },
          );
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              action(
                icon: Icons.home_rounded,
                label: 'Go to Home',
                onTap: () => context.go('/home'),
              ),
              action(
                icon: Icons.school_outlined,
                label: 'Start Learning',
                onTap: () => context.go('/learning'),
              ),
              action(
                icon: Icons.widgets_outlined,
                label: 'Projects',
                onTap: () => context.go('/projects'),
              ),
              action(
                icon: Icons.link_outlined,
                label: 'Resources',
                onTap: () => context.go('/resources'),
              ),
              action(
                icon: Icons.people_rounded,
                label: 'Community',
                onTap: () => context.go('/community'),
              ),
              action(
                icon: Icons.info_outline,
                label: 'About',
                onTap: () => context.go('/about'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return Container(
      color: color.surface,
      padding: const EdgeInsets.only(top: 8, bottom: 10),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _item(
              context,
              icon: Icons.info_outline,
              label: 'About',
              route: '/about',
              selected: _isSelected('/about'),
            ),
            _item(
              context,
              icon: Icons.school_outlined,
              label: 'Start Learning',
              route: '/learning',
              selected: _isSelected('/learning'),
            ),
            _item(
              context,
              icon: Icons.widgets_outlined,
              label: 'Projects',
              route: '/projects',
              selected: _isSelected('/projects'),
            ),
            // Center "+" opens a sheet
            InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => _openCenterSheet(context),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: color.primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: color.primary.withOpacity(0.25), blurRadius: 10, offset: const Offset(0, 6)),
                        ],
                      ),
                      child: Icon(Icons.add, color: color.onPrimary),
                    ),
                    const SizedBox(height: 2),
                    Text('Menu', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color.onSurfaceVariant)),
                  ],
                ),
              ),
            ),
            _item(
              context,
              icon: Icons.link_outlined,
              label: 'Resources',
              route: '/resources',
              selected: _isSelected('/resources'),
            ),
            _item(
              context,
              icon: Icons.people_rounded,
              label: 'Community',
              route: '/community',
              selected: _isSelected('/community'),
            ),
          ],
        ),
      ),
    );
  }
}


