import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:portefolio/core/affichage/screen_size_detector.dart';
import 'package:portefolio/core/provider/providers.dart';
import 'package:portefolio/core/provider/tracking_provider.dart';
import 'package:portefolio/core/service/tracking_service.dart';

import '../../../../constants/app_tab.dart';
import '../../../../core/ui/ui_widgets_extentions.dart';
import '../generator_widgets_extentions.dart';

class MainScaffold extends ConsumerStatefulWidget {
  final Widget child;

  const MainScaffold({super.key, required this.child});

  @override
  ConsumerState<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends ConsumerState<MainScaffold> {
  String? _lastTrackedLocation;

  @override
  void initState() {
    super.initState();
    _trackPageView();
  }

  @override
  void didUpdateWidget(MainScaffold oldWidget) {
    super.didUpdateWidget(oldWidget);
    _trackPageView();
  }

  void _trackPageView() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final location = GoRouterState.of(context).uri.toString();
      if (_lastTrackedLocation == location) return;
      _lastTrackedLocation = location;
      final currentTab = AppTab.fromLocation(location);

      ref.read(trackingServiceProvider).trackInteraction(
        projectId: 'portfolio',
        projectName: 'Portfolio',
        action: TrackingAction.linkClick,
        details: {'page': currentTab.label, 'path': location},
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final currentTab = AppTab.fromLocation(location);
    final config = currentTab.config(context, ref, location: location);
    final info = ref.watch(responsiveInfoProvider);
    final isDesktop = info.size.width >= 1024;
    final theme = Theme.of(context);

    void navigateTo(AppTab tab) {
      ref.read(currentLocationProvider.notifier).setLocation(tab.path);
      context.go(tab.path);
    }

    final showFooter = !location.startsWith('/projects') &&
        !location.startsWith('/experiences');

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !isDesktop,
        titleSpacing: isDesktop ? 24 : null,
        title: isDesktop
            ? Row(
                children: [
                  _BrandMark(onTap: () => navigateTo(AppTab.home)),
                  const SizedBox(width: 24),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (final tab in AppTab.values)
                            Padding(
                              padding: const EdgeInsets.only(right: 4),
                              child: _DesktopNavItem(
                                tab: tab,
                                isActive: tab == currentTab,
                                onTap: () => navigateTo(tab),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              )
            : ResponsiveText.titleLarge(
                config.title,
                overflow: TextOverflow.ellipsis,
              ),
        actions: config.actions,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: theme.colorScheme.outline.withValues(alpha: 0.14),
          ),
        ),
      ),
      drawer: isDesktop
          ? null
          : _MobileNavDrawer(
              currentTab: currentTab,
              onSelectTab: navigateTo,
            ),
      endDrawer: config.drawer,
      body: PageStorage(
        bucket: PageStorageBucket(),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 180),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: child,
          ),
          child: KeyedSubtree(
            key: ValueKey<String>(location),
            child: widget.child,
          ),
        ),
      ),
      bottomNavigationBar: showFooter ? const PortfolioFooter() : null,
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.architecture_outlined,
              size: 20,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(width: 8),
            const Text(
              'Godzyken',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 18,
                letterSpacing: 0.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DesktopNavItem extends StatelessWidget {
  const _DesktopNavItem({
    required this.tab,
    required this.isActive,
    required this.onTap,
  });

  final AppTab tab;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isContact = tab == AppTab.contact;

    if (isContact) {
      return Padding(
        padding: const EdgeInsets.only(left: 8),
        child: FilledButton(
          onPressed: onTap,
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(tab.label),
        ),
      );
    }

    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        backgroundColor: isActive
            ? theme.colorScheme.primary.withValues(alpha: 0.14)
            : Colors.transparent,
        foregroundColor: isActive
            ? theme.colorScheme.primary
            : theme.colorScheme.onSurface.withValues(alpha: 0.85),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Text(
        tab.label,
        style: TextStyle(
          fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
    );
  }
}

class _MobileNavDrawer extends StatelessWidget {
  const _MobileNavDrawer({
    required this.currentTab,
    required this.onSelectTab,
  });

  final AppTab currentTab;
  final ValueChanged<AppTab> onSelectTab;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.architecture_outlined,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'Godzyken',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Consultant AMOA & Architecte de solutions numériques et IA',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color:
                          theme.colorScheme.onSurface.withValues(alpha: 0.72),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  for (final tab in AppTab.values)
                    ListTile(
                      leading: Icon(
                        tab.icon,
                        color: tab == currentTab
                            ? theme.colorScheme.primary
                            : null,
                      ),
                      title: Text(
                        tab.label,
                        style: TextStyle(
                          fontWeight: tab == currentTab
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: tab == currentTab
                              ? theme.colorScheme.primary
                              : null,
                        ),
                      ),
                      selected: tab == currentTab,
                      onTap: () {
                        Navigator.of(context).pop();
                        onSelectTab(tab);
                      },
                    ),
                  const Divider(height: 24),
                  ListTile(
                    leading: const Icon(Icons.fact_check_outlined, size: 20),
                    title: const Text('Diagnostic numérique'),
                    onTap: () {
                      Navigator.of(context).pop();
                      context.go('/diagnostic');
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.psychology_outlined, size: 20),
                    title: const Text('Avatar IA (découverte)'),
                    onTap: () {
                      Navigator.of(context).pop();
                      context.go('/avatar');
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.gavel_outlined, size: 20),
                    title: const Text('Mentions légales & RGPD'),
                    onTap: () {
                      Navigator.of(context).pop();
                      context.go('/legal');
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
