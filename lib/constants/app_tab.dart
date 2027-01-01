import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/provider/json_data_provider.dart';
import '../features/experience/views/widgets/experience_filter_chips.dart';

class AppBarConfig {
  final String title;
  final List<Widget> actions;
  final Widget? drawer;

  const AppBarConfig({
    required this.title,
    this.actions = const [],
    this.drawer,
  });
}

/// Navigation principale orientée conseil & conversion (7 pages).
enum AppTab {
  home(path: '/', label: 'Accueil', icon: Icons.home_outlined),
  expertises(
      path: '/expertises',
      label: 'Expertises',
      icon: Icons.architecture_outlined),
  offres(path: '/offres', label: 'Offres', icon: Icons.layers_outlined),
  methodologie(
      path: '/methodologie', label: 'Méthodologie', icon: Icons.route_outlined),
  realisations(
      path: '/realisations', label: 'Réalisations', icon: Icons.work_outline),
  aPropos(path: '/a-propos', label: 'À propos', icon: Icons.person_outline),
  contact(path: '/contact', label: 'Contact', icon: Icons.mail_outline);

  final String path;
  final String label;
  final IconData icon;

  const AppTab({required this.path, required this.label, required this.icon});

  /// Chaque onglet expose sa configuration d'AppBar.
  AppBarConfig config(BuildContext context, WidgetRef ref,
      {String location = '/'}) {
    switch (this) {
      case AppTab.home:
        return AppBarConfig(
          title: 'Godzyken',
          actions: [
            IconButton(
              icon: const Icon(Icons.palette_outlined),
              tooltip: 'Personnaliser le thème',
              onPressed: () => context.pushNamed('theme_settings'),
            ),
          ],
        );

      case AppTab.expertises:
        return const AppBarConfig(title: 'Expertises');

      case AppTab.offres:
        return const AppBarConfig(title: 'Offres');

      case AppTab.methodologie:
        return const AppBarConfig(title: 'Méthodologie');

      case AppTab.realisations:
        return const AppBarConfig(title: 'Réalisations');

      case AppTab.aPropos:
        if (location.startsWith('/experiences')) {
          final expAsync = ref.watch(experiencesProvider);
          return AppBarConfig(
            title: 'Parcours détaillé',
            drawer: Drawer(
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: expAsync.when(
                    data: (allExperiences) {
                      final allTags =
                          allExperiences.expand((e) => e.tags).toSet().toList();
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Filtres',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Expanded(
                            child: SingleChildScrollView(
                              child: ExperienceFilterChips(tags: allTags),
                            ),
                          ),
                        ],
                      );
                    },
                    error: (e, _) =>
                        Text('Erreur de chargement: ${e.toString()}'),
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                  ),
                ),
              ),
            ),
          );
        }
        return const AppBarConfig(title: 'À propos');

      case AppTab.contact:
        return const AppBarConfig(title: 'Contact');
    }
  }

  static AppTab fromLocation(String location) {
    if (location.startsWith('/expertises')) return AppTab.expertises;
    if (location.startsWith('/offres') || location.startsWith('/tarifs')) {
      return AppTab.offres;
    }
    if (location.startsWith('/methodologie')) return AppTab.methodologie;
    if (location.startsWith('/realisations') ||
        location.startsWith('/projects')) {
      return AppTab.realisations;
    }
    if (location.startsWith('/a-propos') ||
        location.startsWith('/experiences')) {
      return AppTab.aPropos;
    }
    if (location.startsWith('/contact')) return AppTab.contact;
    return AppTab.home;
  }
}
