import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/affichage/screen_size_detector.dart';
import '../../../../core/ui/widgets/responsive_text.dart';
import '../../../../core/ui/widgets/seo_wrapper.dart';
import '../../../parametres/themes/views/widgets/space_background.dart';

/// Page Mentions légales & Confidentialité (`/legal`) intégrée dans `MainScaffold`
/// sans double `AppBar` et alignée sur la stack technique réelle.
class LegalMentionsScreen extends ConsumerWidget {
  const LegalMentionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final info = ref.watch(responsiveInfoProvider);
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return SeoWrapper(
      title: 'Mentions légales & Confidentialité | Godzyken',
      description:
          'Mentions légales, politique RGPD et traitements techniques du site professionnel Godzyken.',
      url: 'https://godzyken.github.io/portefolio/legal',
      child: SpaceBackground(
        primaryColor: primary,
        secondaryColor: theme.colorScheme.secondary,
        starCount: 35,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: info.isMobile ? 16 : 36,
              vertical: info.isMobile ? 20 : 36,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: primary.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: primary.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Text(
                        'MENTIONS LÉGALES & RGPD',
                        style: TextStyle(
                          color: primary,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    ResponsiveText.headlineMedium(
                      'Mentions légales & politique de confidentialité',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 24),
                    const _LegalCard(
                      title: '1. Éditeur et hébergement',
                      body:
                          'Ce site professionnel est édité par Emryck Doré (Godzyken) — Consultant AMOA & Architecte de solutions numériques et IA.\n'
                          'URL publique : https://godzyken.github.io/portefolio\n'
                          'Hébergement statique : GitHub Pages (GitHub, Inc.).\n'
                          'Contact : exclusivement via le formulaire dédié sur /contact.',
                    ),
                    const _LegalCard(
                      title: '2. Données collectées via les formulaires',
                      body:
                          'Les informations saisies sur le formulaire /contact (nom, entreprise facultative, adresse e-mail, type de projet, description du besoin, niveau d’avancement, budget et délai indicatifs) ou sur /diagnostic sont collectées uniquement avec votre consentement explicite afin d’étudier votre demande et de vous répondre.\n'
                          'Aucune donnée personnelle n’est vendue, cédée ou exploitée à des fins publicitaires.',
                    ),
                    const _LegalCard(
                      title: '3. Sous-traitants techniques utilisés',
                      body:
                          '• EmailJS : acheminement sécurisé des demandes envoyées depuis les formulaires.\n'
                          '• Supabase : persistance technique et authentification de l’espace d’administration privé.\n'
                          '• Cloudflare Turnstile : vérification anti-bot sur les formulaires publics et l’authentification administrateur lorsque la clé est activée.\n'
                          '• GitHub Pages : diffusion des fichiers web statiques.',
                    ),
                    const _LegalCard(
                      title: '4. Cookies et traceurs locaux',
                      body:
                          'Le site n’utilise pas de régie publicitaire. Des préférences locales (ex. thème visuel) peuvent être mémorisées dans le stockage du navigateur. Lorsqu’il est activé, Cloudflare Turnstile applique ses propres contrôles techniques de sécurité anti-spam.',
                    ),
                    const _LegalCard(
                      title: '5. Durée de conservation & droits RGPD',
                      body:
                          'Les messages issus des formulaires sont conservés au maximum 12 mois dans le cadre du suivi de votre prise de contact.\n'
                          'Conformément au RGPD, vous disposez d’un droit d’accès, de rectification, d’opposition et de suppression de vos données en formulant une demande via la page /contact.',
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 10,
                      children: [
                        FilledButton.icon(
                          onPressed: () => context.go('/contact'),
                          icon: const Icon(Icons.mail_outline),
                          label: const Text('Aller au formulaire de contact'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () => context.go('/'),
                          icon: const Icon(Icons.home_outlined),
                          label: const Text('Retour à l’accueil'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Dernière mise à jour : Janvier 2027',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LegalCard extends StatelessWidget {
  const _LegalCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.22),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsiveText.titleMedium(
            title,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          SelectableText(
            body,
            style: theme.textTheme.bodyMedium?.copyWith(
              height: 1.55,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.86),
            ),
          ),
        ],
      ),
    );
  }
}
