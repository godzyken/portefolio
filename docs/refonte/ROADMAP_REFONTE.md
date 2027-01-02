# Roadmap de Refonte — Portfolio Godzyken

- **Branche** : `feature/refonte-positionnement`
- **Principe** : exécution incrémentale par mission validée (aucune refonte destructive non contrôlée).

---

## Mission 0 — Audit de l'existant
- **Objectif** : établir un état des lieux complet technique, éditorial, UX/UI, commercial et SEO sans modifier le code.
- **Périmètre** : repository complet (`lib/`, `assets/`, `web/`, `supabase/`, `docs/`, `.ai/`).
- **Fichiers concernés** : lecture seule (`docs/refonte/AUDIT_PORTFOLIO.md`).
- **Dépendances** : aucune.
- **Tâches** : scanner l'existant, cartographier routes/données/assets, identifier bugs et incohérences, recenser les points d'arbitrage.
- **Résultat attendu** : rapport validé + 6 arbitrages tranchés.
- **Critères d'acceptation** : aucune modification de code avant validation.
- **État d'avancement** : ✅ **Terminée & validée**.
- **Points bloquants** : aucun.

---

## Mission 1 — Architecture éditoriale et commerciale
- **Objectif** : formaliser la cible éditoriale, la navigation, les 7 offres (« Sur devis »), les règles de transparence projets et le plan de tests.
- **Périmètre** : documentation de pilotage (`docs/refonte/`) et alignement `.ai/`.
- **Fichiers concernés** : `docs/refonte/*.md`, `.ai/PROJECT.md`, `.ai/DECISIONS.md`, `.ai/ROADMAP.md`, `.ai/TASKS.md`.
- **Dépendances** : Mission 0.
- **Tâches** : créer la branche `feature/refonte-positionnement`, rédiger les 7 documents de pilotage, documenter l'ADR de pivot stratégique.
- **Résultat attendu** : cadre complet validé avant toute modification de `lib/` ou `assets/`.
- **Critères d'acceptation** : chaque page a un objectif, une cible et un CTA ; tous les arbitrages validés y sont intégrés.
- **État d'avancement** : ✅ **Terminée & validée**.
- **Points bloquants** : aucun (`docs/audit_infrastructure/` déplacé vers `emap_services/docs/`).

---

## Mission 2 — Navigation, Socle Technique & Refonte de l'Accueil
- **Objectif** : refondre la navigation (7 entrées desktop + drawer mobile), retirer les dettes critiques (`showPerformanceOverlay`, double `ProviderScope`, FAB avatar, transition 3D), créer les données publiques propres et refondre la page d'accueil.
- **Périmètre** : `lib/app.dart`, `lib/main.dart`, `lib/constants/app_tab.dart`, `lib/core/routes/router.dart`, `lib/features/generator/views/screens/main_scaffold.dart`, `lib/features/generator/views/widgets/footer_bottom_bar.dart`, `lib/features/home/**`, `assets/data/positioning.json` (nouveau) / retrait du couplage public à `business_plan.json`.
- **Dépendances** : Mission 1.
- **Tâches** :
  - Navbar horizontale desktop (`>= 1024 px`) + Drawer mobile.
  - Transition `FadeTransition` sobre (150–200 ms).
  - Hero Godzyken (2 CTAs max : *Présenter mon projet* / *Découvrir les expertises*).
  - Section 7 problématiques clients.
  - Chaîne de valeur 9 étapes cliquable.
  - Synthèse 6 expertises + aperçu 3 réalisations transparentes.
  - Retrait du FAB permanent `/avatar` (conservé en lien discret footer).
  - Suppression de `showPerformanceOverlay: true` et simplification du `ProviderScope`.
- **Résultat attendu** : accueil crédible auprès des décideurs, compréhensible en quelques secondes.
- **Critères d'acceptation** : `dart format`, `flutter analyze`, `flutter test` verts ; zéro prix affiché ; zéro stat inventée.
- **État d'avancement** : ✅ **Terminée & validée (`24e7e70`)**.
- **Points bloquants** : aucun.

---

## Mission 3 — Pages Expertises & Catalogue des 7 Offres (« Sur devis »)
- **Objectif** : créer `/expertises` (chaîne de valeur intégrée) et refondre `/offres` + `/offres/:id` pour exposer les 7 offres détaillées en 100 % « Sur devis » tout en conservant `/admin`.
- **Périmètre** : `assets/data/offers.json`, `assets/data/expertises.json`, `lib/features/offers/**`, nouvelle feature ou écran `expertises`, `lib/core/provider/pricing_provider.dart`, `lib/features/generator/views/widgets/slider_service_widget.dart`.
- **Dépendances** : Mission 2.
- **Tâches** :
  - Intégrer les 7 offres avec les 9 rubriques obligatoires.
  - Masquer tous les montants, fourchettes marché et blocs portage côté public.
  - Conserver intégralement `/admin` et l'auth Supabase.
  - Corriger le lien `/tarifs/:id` hérité dans `slider_service_widget.dart`.
  - Intégrer les écrans `/offres` dans le `ShellRoute` (footer + navigation persistants).
- **Résultat attendu** : un dirigeant non technique comprend clairement chaque prestation, ses livrables et ses limites.
- **Critères d'acceptation** : zéro montant affiché côté public ; garde-fous IA/AMOA présents ; navigation cohérente.
- **État d'avancement** : ✅ **Terminée & validée (`d67b16c`)**.
- **Points bloquants** : aucun.

---

## Mission 4 — Méthodologie & Collaboration Client
- **Objectif** : construire `/methodologie` (7 phases, responsabilités client, encadré pédagogique AMOA).
- **Périmètre** : `assets/data/methodology.json`, `lib/features/methodology/**` (ou section dédiée), route `/methodologie`.
- **Dépendances** : Mission 2.
- **Tâches** :
  - Présenter les 7 phases avec livrables et rôle client.
  - Section dédiée *Implication du client* (8 responsabilités).
  - Encadré pédagogique : *« Le développeur construit la solution. Le client valide qu'elle répond à son métier. L'AMOA organise cette convergence. »*
  - Relier les 9 étapes cliquables de l'accueil aux phases correspondantes.
- **Résultat attendu** : visibilité totale sur la contribution indispensable du client.
- **Critères d'acceptation** : responsive desktop/mobile, textes clairs et actionnables.
- **État d'avancement** : ✅ **Terminée & validée (`0c3764a`)**.
- **Points bloquants** : aucun.

---

## Mission 5 — Réalisations & Études de Cas
- **Objectif** : refondre `/realisations` (avec alias `/projects`) : séparation par statut, fiches structurées en 13 rubriques, anonymisation complète d'EMAP-82, retrait de tous les KPI simulés/projetés et exclusion stricte d'`Egote Live` / `Compta4me`.
- **Périmètre** : `assets/data/projects.json`, `assets/data/experiences.json`, `lib/features/projets/**`, `lib/features/generator/services/section_manager.dart`, `lib/features/projets/data/analytics_repository.dart`, `supabase/functions/send-recovery/index.ts` (note/nettoyage email si pertinent).
- **Dépendances** : Mission 2.
- **Tâches** :
  - Reclasser `Egote Services` et `BatTrack` en **En développement** sans KPI projetés/simulés.
  - Anonymiser `EMAP-82` (titre générique BTP, suppression `emap-82.fr`, dépôt GitHub, `donnéesFinancières`, captures identifiantes).
  - Exclure `Egote Live` et `Compta4me`.
  - Structurer chaque fiche autour des 13 rubriques métier/technique.
  - Séparer visuellement *Opérationnels / En développement / Prototypes & démonstrateurs / Études de cas anonymisées*.
- **Résultat attendu** : portfolio probant, honnête et orienté résolution de problème métier.
- **Critères d'acceptation** : zéro mention publique d'`emap-82.fr`, `EMAP-82`, `Egote Live`, `Compta4me` ni KPI simulé.
- **État d'avancement** : ✅ **Terminée (en attente de validation avant Mission 6)**.
- **Points bloquants** : aucun.

---

## Mission 6 — Page À propos (`/a-propos`)
- **Objectif** : créer une vraie route `/a-propos` mettant en valeur la cohérence du parcours (architecture/habitat/DAO → CDA → web/mobile/industriel → santé → Flutter → IA) et les 7 compétences transversales.
- **Périmètre** : `lib/features/about/**`, route `/a-propos`, nettoyage des refs `AboutSection` dupliquées dans `ContactScreen`.
- **Dépendances** : Mission 2.
- **Tâches** :
  - Retirer le `97% Satisfaction client` codé en dur.
  - Rédiger un récit cohérent basé uniquement sur `parcours_pro.md`.
  - Relier discrètement `/experiences` pour la frise complète.
- **Résultat attendu** : identité crédible reliant AMOA, architecture et développement.
- **Critères d'acceptation** : aucune stat inventée, pas de format CV chronologique brut.
- **État d'avancement** : ✅ **Terminée (en attente de validation avant Mission 7)**.
- **Points bloquants** : aucun.

---

## Mission 7 — Contact, Conversion & RGPD
- **Objectif** : simplifier vers **2 parcours clairs (`/contact` + `/diagnostic`)**, compléter le formulaire B2B, ajouter Turnstile + RGPD, mettre à jour `/legal` (sans double `AppBar`) et rediriger les wizards redondants.
- **Périmètre** : `lib/features/contact/**`, `lib/features/diagnostic/**`, `lib/features/about/views/screens/legal_mentions_screen.dart`, `lib/core/routes/router.dart`.
- **Dépendances** : Mission 2.
- **Tâches** :
  - Champs complets : Nom, Entreprise, E-mail, Type de projet (pré-remplissable `?type=...`), Description, Niveau d'avancement, Budget indicatif facultatif, Délai envisagé, Consentement RGPD.
  - Intégration `CloudflareTurnstile` si configuré.
  - Suppression du faux fallback WhatsApp `'33600000000'`.
  - Rationalisation de `/start-project` et `/project-wizard` vers `/contact` ou `/diagnostic`.
  - Mise à jour `/legal` (stack réelle : Supabase, EmailJS, Cloudflare Turnstile, GitHub Pages) dans `MainScaffold`.
- **Résultat attendu** : tunnel de conversion clair, sécurisé et conforme.
- **Critères d'acceptation** : validation champs, consentement bloquant, confirmation d'envoi, zéro coordonnée inventée.
- **État d'avancement** : ✅ **Terminée (en attente de validation avant Mission 7)**.
- **Points bloquants** : aucun.

---

## Mission 8 — QA, SEO, Performance, Nettoyage & Déploiement
- **Objectif** : garantir un portfolio publiable, propre, rapide et référençable.
- **Périmètre** : `lib/core/ui/widgets/seo_wrapper.dart`, `web/index.html`, `web/sitemap.xml`, `prerender_web.py`, nettoyage code mort (`BubbleNavigationMenu`, `PricingRationaleScreen`, dépendance `emailjs` si inutile), tests & build Web.
- **Dépendances** : Missions 2 à 7.
- **Tâches** :
  - Corriger `SeoWrapper` (`property: 'og:...'`) et couvrir toutes les pages publiques.
  - Mettre à jour `web/index.html` (identité Godzyken, JSON-LD, noscript, durcissement CSP).
  - Mettre à jour `prerender_web.py` et `web/sitemap.xml` pour toutes les nouvelles routes.
  - Évaluer/convertir les images lourdes en AVIF via Squoosh selon `ADR-003`.
  - Exécuter `dart format`, `flutter analyze`, `flutter test`, `flutter build web --release`.
  - Vérifier `git diff` et préparer la documentation de déploiement.
- **Résultat attendu** : build de production vert et SEO opérationnel.
- **Critères d'acceptation** : 0 erreur analyze, tests verts, vérification liens et responsive (mobile/tablette/desktop).
- **État d'avancement** : ✅ **Terminée (en attente de validation avant Mission 7)**.
- **Points bloquants** : aucun.
