import 'package:flutter/material.dart';
import 'package:sibena_web/shared/widgets/web_scaffold.dart';
import 'package:sibena_web/shared/utils/no_transition_route.dart';
import 'package:sibena_web/features/dashboard/pages/dashboard_page.dart';
import 'package:sibena_web/features/bencana/pages/bencana_list_page.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final scaffold = context.findAncestorWidgetOfExactType<WebScaffold>();
    final child = scaffold?.child;

    return Container(
      width: 250,
      color: const Color(0xFF1E293B),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'SIBENA',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(color: Colors.white),
            ),
          ),
          const SizedBox(height: 32),

          _SidebarItem(
            icon: Icons.dashboard,
            label: 'Dashboard',
            active: child is DashboardPage,
            onTap: () {
              Navigator.pushReplacement(
                context,
                NoTransitionRoute(
                  page: const WebScaffold(
                    child: DashboardPage(),
                  ),
                ),
              );
            },
          ),

          _SidebarItem(
            icon: Icons.warning_amber_rounded,
            label: 'Bencana',
            active: child is BencanaListPage,
            onTap: () {
              Navigator.pushReplacement(
                context,
                NoTransitionRoute(
                  page: const WebScaffold(
                    child: BencanaListPage(),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback? onTap;

  const _SidebarItem({
    required this.icon,
    required this.label,
    this.active = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          color: active ? Colors.white12 : Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            children: [
              Icon(icon, color: Colors.white70),
              const SizedBox(width: 12),
              Text(
                label,
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
