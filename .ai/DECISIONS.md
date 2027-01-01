# Architecture Decisions

## ADR-001

### Decision

Utilisation de Riverpod 3.x pour le state management global.

### Reason

Besoin de réactivité forte, testabilité et découplage des services.

### Date

2026-09-02

### Status

Accepted

## ADR-002

### Decision

Utilisation d'une architecture Feature-First.

### Reason

Facilite la scalabilité et le travail isolé sur chaque section du portfolio.

### Date

2026-09-02

### Status

Accepted

## ADR-003

### Decision

Utilisation obligatoire de Squoosh pour l'optimisation des images du projet au format **AVIF**.

### Reason

Le format AVIF offre une compression supérieure au WebP et JPEG, garantissant des temps de chargement ultra-rapides sur Netlify (SEO et performance) et minimisant l'empreinte du dépôt Git.

### Date

2026-09-02

### Status

Accepted

## ADR-004

### Decision

Mise en place de redirections par dossiers statiques (`web/<slug>/index.html`) pour les landing pages et démos hébergées sur GitHub Pages.

### Reason

Les URLs longues type `godzyken.github.io/portefolio/demos/demo_btp1.html` ne sont pas pratiques à partager. GitHub Pages hébergeant des fichiers statiques, l'utilisation de dossiers dédiés contenant un `index.html` avec méta-rafraîchissement et redirection JavaScript (`window.location.replace`) permet d'obtenir des URLs courtes et propres (`godzyken.github.io/portefolio/btp`, `godzyken.github.io/portefolio/demo-btp`) tout en facilitant l'ajout de futures landing pages.

### Date

2026-03-24

### Status

Accepted

## ADR-005

### Decision

Alignement stratégique du portfolio et de ses projets sur le référentiel **Chef de Projet UX/UI Design** (WIS - Bachelor Chef de Projet Digital - UX Design Track / RNCP 36467).

### Reason

Démontrer l'expertise à la croisée du développement technique et de la conception centrée utilisateur (UX Research, wireframing, prototypage, storytelling émotionnel, gestion de projet agile, et optimisation continue des interfaces).

### Date

2026-03-24

### Status

Superseded by ADR-008

## ADR-007

### Decision

Intégration du document `parcours_pro.md` dans l'écosystème du portfolio (`assets/data/experiences.json`, RAG Avatar IA, et framework de maturité technique).

### Reason

Enrichir le parcours professionnel d'Emryck Doré avec ses réalisations réelles, son socle de formation AFPA 2009, ses responsabilités AMOA/CCTP chez Apside, l'outil de collecte et réplication géolocalisée en Startup Nursery, et l'application métier prévisionnelle chez JC Aubry. Cet enrichissement alimente directement le RAG de l'Avatar IA pour des réponses ultra-précises aux visiteurs et recruteurs.

### Date

2026-03-24

### Status

Accepted

## ADR-008

### Decision

Pivot stratégique du portfolio vers le positionnement **Godzyken — Consultant AMOA & Architecte de solutions numériques et IA**, avec les règles structurantes suivantes :
1. Navigation principale en 7 pages (`Accueil`, `Expertises`, `Offres`, `Méthodologie`, `Réalisations`, `À propos`, `Contact`).
2. Tarification publique **100 % « Sur devis »** (masquage de tous les montants/portage/business_plan côté visiteur), avec conservation du back-office `/admin` et de son authentification Supabase.
3. Simplification de la conversion vers **2 parcours clairs (`/contact` + `/diagnostic`)** ; `/avatar` conservé en outil discret secondaire et retrait du FAB permanent sur l'accueil.
4. Probité stricte des réalisations : retrait de tous les KPI simulés/projetés, reclassement d'`Egote Services` et `BatTrack` en **« En développement »**, anonymisation complète d'`EMAP-82` (son dossier `docs/audit_infrastructure/` devant rejoindre son projet racine), et exclusion temporaire d'`Egote Live` et `Compta4me`.
5. Pilotage incrémental documenté dans `docs/refonte/` sur la branche `feature/refonte-positionnement`.

### Reason

Transformer le portfolio en une vitrine de conseil et d'ingénierie numérique crédible auprès des dirigeants et décideurs B2B, sans affirmation non vérifiée ni dispersion des parcours de conversion.

### Date

2027-01-01

### Status

Accepted
