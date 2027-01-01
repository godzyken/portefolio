import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:portefolio/core/affichage/screen_size_detector.dart';
import 'package:portefolio/core/ui/ui_widgets_extentions.dart';

class PortfolioFooter extends ConsumerWidget {
  const PortfolioFooter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final info = ref.watch(responsiveInfoProvider);
    final isMobile = info.isMobile;

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.92),
        border: Border(
          top: BorderSide(
            color: theme.colorScheme.outline.withValues(alpha: 0.14),
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Wrap(
            spacing: isMobile ? 12 : 24,
            runSpacing: isMobile ? 6 : 8,
            alignment: WrapAlignment.center,
            children: [
              _buildFooterInfo(
                context,
                theme,
                info,
                Icons.description_outlined,
                'Prestations sur devis',
                route: '/offres',
              ),
              _buildFooterInfo(
                context,
                theme,
                info,
                Icons.fact_check_outlined,
                'Diagnostic d’orientation',
                route: '/diagnostic',
              ),
              _buildFooterInfo(
                context,
                theme,
                info,
                Icons.psychology_outlined,
                'Avatar IA (découverte)',
                route: '/avatar',
              ),
              _buildFooterInfo(
                context,
                theme,
                info,
                Icons.gavel_outlined,
                'Mentions légales & RGPD',
                route: '/legal',
              ),
            ],
          ),
          const SizedBox(height: 8),
          _SecretAdminTrigger(year: DateTime.now().year),
        ],
      ),
    );
  }

  Widget _buildFooterInfo(
    BuildContext context,
    ThemeData theme,
    ResponsiveInfo info,
    IconData icon,
    String text, {
    String? route,
  }) {
    final isMobile = info.isMobile;
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: isMobile ? 15 : 16,
          color: theme.colorScheme.primary.withValues(alpha: 0.85),
        ),
        const SizedBox(width: 6),
        ResponsiveText.bodySmall(
          text,
          style: TextStyle(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.78),
          ),
        ),
      ],
    );

    if (route == null) return content;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        hoverColor: theme.colorScheme.primary.withValues(alpha: 0.08),
        onTap: () => context.go(route),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          child: content,
        ),
      ),
    );
  }
}

/// Le texte de copyright ordinaire, mais 5 taps rapides (moins de 2s entre
/// chaque) ouvrent l'écran de connexion admin. Aucune indication visuelle :
/// c'est le seul moyen d'accéder à `/admin/login` depuis le site public.
class _SecretAdminTrigger extends StatefulWidget {
  const _SecretAdminTrigger({required this.year});
  final int year;

  @override
  State<_SecretAdminTrigger> createState() => _SecretAdminTriggerState();
}

class _SecretAdminTriggerState extends State<_SecretAdminTrigger> {
  static const _requiredTaps = 5;
  static const _resetDelay = Duration(seconds: 2);

  int _tapCount = 0;
  DateTime? _lastTap;

  void _onTap() {
    final now = DateTime.now();
    if (_lastTap == null || now.difference(_lastTap!) > _resetDelay) {
      _tapCount = 1;
    } else {
      _tapCount++;
    }
    _lastTap = now;

    if (_tapCount >= _requiredTaps) {
      _tapCount = 0;
      context.push('/admin/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _onTap,
      child: ResponsiveText.bodySmall(
        '© ${widget.year} Godzyken — Consultant AMOA & Architecte de solutions numériques et IA.',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.58),
        ),
      ),
    );
  }
}
