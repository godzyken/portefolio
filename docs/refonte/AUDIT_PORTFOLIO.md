# Audit du Portfolio Existant — Godzyken (Mission 0)

- **Branche de référence** : `feature/refonte-positionnement` (créée depuis `master` @ `4d3f031`)
- **Date** : 2027-01-01
- **Statut** : Validé avec arbitrages (prêt pour exécution progressive)

---

## 1. Architecture actuelle

### Stack technique
- **Framework** : Flutter (`>=3.47.0` dans `pubspec.yaml`, Dart `>=3.0.0 <5.0.0`), architecture **Feature-First**.
- **State management & navigation** : Riverpod 3.x (`flutter_riverpod: ^3.0.3`), GoRouter 18.x (`go_router: ^18.0.0`).
- **Backend & services** : Supabase (`supabase_flutter`), EmailJS via HTTP REST direct (`lib/features/contact/services/emailjs_service.dart`), Cloudflare Turnstile, Google Sign-In / Calendar, WakaTime.
- **UI & médias** : `flutter_animate`, `rive`, `lottie`, `model_viewer_plus`, `fl_chart`, `flutter_map`, `flutter_markdown_plus`, `flutter_mermaid`, `pdf`/`printing`.
- **Hébergement & SEO** : GitHub Pages (`https://godzyken.github.io/portefolio/`), `HashUrlStrategy` (`lib/main.dart`), pré-rendu Python (`prerender_web.py`), `seo: ^0.0.10`.
- **Assets** : **27,74 Mo** (`assets/` : 456 `.webp`, 107 `.svg`, 1 `.glb`, 1 `.riv`, 1 `.json`, **0 `.avif`**).

### Cartographie des routes (`lib/core/routes/router.dart`)
- **Init** : `/splash`.
- **ShellRoute (`MainScaffold`)** : `/`, `/experiences`, `/projects`, `/projects/pdf`, `/contact`, `/diagnostic`, `/avatar`, `/legal`, `/theme_settings`, `/wakatime_settings`.
- **Hors Shell** : `/offres`, `/offres/:serviceId`, `/tarifs/:serviceId` (compatibilité).
- **Tunnels parallèles** : `/start-project`, `/project-wizard`.
- **Landing pages** : `/landing/flutter`, `/landing/amoa` (avec dossiers HTML dupliqués dans `web/`).
- **Admin** : `/admin/login`, `/admin/auth/reset`, `/admin` (accès par 5 taps sur le copyright du footer).
- **Absentes** : `/expertises`, `/methodologie`, `/a-propos` (`AboutSection` est intégrée deux fois dans `ContactScreen`).

### Navigation actuelle (`lib/constants/app_tab.dart`)
6 entrées masquées dans un `PopupMenuButton` hamburger (y compris sur desktop) : `Home`, `Exp`, `Projets`, `Avatar IA`, `Contact`, `Cadrer un projet`.

---

## 2. Points forts à conserver

1. Socle technique moderne (Feature-First, Riverpod 3.x, GoRouter, Supabase) : évolution modulaire suffisante.
2. Composants UI réutilisables : `SectionBuilder`, `BulletListBuilder`, `SmartImage`, `ResponsiveInfo`/`ResponsiveText`, `ErrorBoundary`, `AppLogger`, `TrackingService`.
3. Briques métier réutilisables : `diagnostic`, `offers` (squelette catalogue/détail), `avatar` (RAG), `projets` (artefacts Markdown GitHub, export PDF), espace `/admin` (auth + Turnstile).
4. Matière réelle documentée : `parcours_pro.md` (AFPA 2009, 2RouesVertes, Startup Nursery / désengorgement hospitalier, Jean Claude Aubry, Apside MIPI / CCTP).
5. Pipeline SEO/CI existant (`prerender_web.py`, `sitemap.xml`, `robots.txt`, `.github/workflows/deploy.yml`).

---

## 3. Incohérences identifiées & risques

### Positionnement
- `.ai/PROJECT.md` / `ADR-005` : « Chef de Projet UX/UI Design (WIS / RNCP 36467) ».
- `home_screen.dart` : « Développeur Flutter & Architecte Logiciel ».
- `web/index.html` : « Développeur Flutter & Chef de projet digital ».
- Alternance éditoriale « je » / « nous » / « cabinet » (`business_story_section.dart`).

### Données, chiffres & confidentialité
- `assets/data/projects.json` :
  - `Egote Services` (`projet_4`) : projections ROI (`200%`, `1114%`, `gainCA: "+5%/an"`, `satisfaction: "4.6/5"`, ventes/vidéos) présentées dans `resultsMap`.
  - `bat_track_v1` (`projet_5`) : KPI fictifs/simulés (`clients: "120+"`, `projects: "80+"`, `roi: "210%"`, `pdfGenerated: "3k+/mois"`, `iotUpdates: "1.2k+/jour"`) alors que l'IoT et WebSocket sont simulés.
  - `emap_services` (`projet_11`) : nom, URL `emap-82.fr`, dépôt GitHub, `donnéesFinancières` (scénarios CA/revenu net/seuil rentabilité), ROI `185%`, taux de conversion `8.5%` exposés publiquement.
- `assets/data/business_plan.json` : prévisions financières internes (80 k€ → 700 k€ CA) et grilles TJM/forfaits bundlées dans l'app client.
- `assets/data/expertise.json` : mélange deux schémas JSON incompatibles (`service_id` + grilles portage vs `serviceId` + compétences).
- `about_screens.dart` : statistique codée en dur `97% Satisfaction client`.
- `animated_stats_section.dart` : affiche `+90% Niveau d'expertise moyen` (avec un `+` codé en dur devant un pourcentage).
- `docs/audit_infrastructure/` : documentation spécifique EMAP-82 (contexte facturation/transfert) à sortir vers le projet racine EMAP-82 (hors périmètre automatique du repo tant que le chemin cible n'est pas fourni).
- `supabase/functions/send-recovery/index.ts` : référence `alveges.mass@emap-82.fr`.

### Tarification
- Montants fixes (`4 500 €`, `9 000 €`, `15 000 €`, `14 000 €`) et calculs portage exposés dans `services.json`, `expertise.json`, `OfferDetailScreen` et `supabase/migrations/20261026_offres_amoa_desktop.sql`.

---

## 4. Dettes techniques, bugs & SEO

- `lib/app.dart:32` : `showPerformanceOverlay: true` actif au chargement du thème.
- `lib/main.dart:165-176` : double `ProviderScope` (`UncontrolledProviderScope` + `ProviderScope` imbriqué) + code commenté.
- `lib/features/experience/views/screens/experiences_screen.dart` : double écoute `ref.listenManual` + `ref.listen`.
- `lib/features/contact/services/contact_form_service.dart:38` : fallback WhatsApp `'33600000000'`.
- `ContactForm` sans anti-spam `CloudflareTurnstile`, sans consentement RGPD, sans champs B2B (entreprise, type de projet, avancement, budget facultatif, délai).
- Code mort : `BubbleNavigationMenu`, `PricingRationaleScreen`, dépendance `emailjs` non utilisée directement.
- URL héritée : `slider_service_widget.dart` pointe vers `/tarifs/${service.id}`.
- Navigation : `OffersCatalogScreen`, `OfferDetailScreen`, `DiagnosticScreen`, `LegalMentionsScreen` avec `Scaffold`/`AppBar` dupliqués ou hors `ShellRoute`.
- Transition 3D `rotateY` (600 ms) peu adaptée à une posture de conseil B2B.
- SEO : `HashUrlStrategy` vs URLs en chemin dans `sitemap.xml` / `prerender_web.py` ; `SeoWrapper` utilise `name: 'og:...'` au lieu de `property: 'og:...'` ; pages clés manquantes dans `prerender_web.py` ; CSP trop permissive (`default-src * 'unsafe-inline' 'unsafe-eval'`).
- `.ai/DECISIONS.md` : `ADR-004` dupliqué trois fois.
- `assets/images` : 0 fichier AVIF malgré `ADR-003`.

---

## 5. Arbitrages validés par le porteur de projet

1. **EMAP-82** : anonymisation complète dans le portfolio public. Le dossier `docs/audit_infrastructure/` a vocation à être déplacé vers le projet racine EMAP-82 (ne pas supprimer sans confirmation du chemin de destination).
2. **Egote Live & Compta4me** : **non dévoilés** pour l'instant — laissés en attente / hors vitrine.
3. **Egote Services & bat_track_v1** : retrait intégral des KPI simulés/projetés et reclassement explicite en **« En développement »**.
4. **Tarification** : masquage total des montants, comparatifs prix et détails portage côté public → **100 % « Sur devis »**, tout en conservant le back-office `/admin` et son authentification Supabase.
5. **Parcours de conversion & Avatar IA** : simplification vers **2 parcours clairs (`/contact` + `/diagnostic`)** ; `/avatar` devient un **outil discret secondaire** ; **retrait du FAB permanent** sur l'accueil.
6. **Git** : tout le travail est réalisé sur la branche **`feature/refonte-positionnement`**.
