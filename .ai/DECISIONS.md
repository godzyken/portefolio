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

## ADR-004

### Decision

Mise en place de redirections par dossiers statiques (`web/<slug>/index.html`) pour les landing pages et démos hébergées sur GitHub Pages.

### Reason

Les URLs longues type `godzyken.github.io/portefolio/demos/demo_btp1.html` ne sont pas pratiques à partager. GitHub Pages hébergeant des fichiers statiques, l'utilisation de dossiers dédiés contenant un `index.html` avec méta-rafraîchissement et redirection JavaScript (`window.location.replace`) permet d'obtenir des URLs courtes et propres (`godzyken.github.io/portefolio/btp`, `godzyken.github.io/portefolio/demo-btp`) tout en facilitant l'ajout de futures landing pages.

### Date

2026-03-24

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

## ADR-004

### Decision

Mise en place de redirections par dossiers statiques (`web/<slug>/index.html`) pour les landing pages et démos hébergées sur GitHub Pages.

### Reason

Les URLs longues type `godzyken.github.io/portefolio/demos/demo_btp1.html` ne sont pas pratiques à partager. GitHub Pages hébergeant des fichiers statiques, l'utilisation de dossiers dédiés contenant un `index.html` avec méta-rafraîchissement et redirection JavaScript (`window.location.replace`) permet d'obtenir des URLs courtes et propres (`godzyken.github.io/portefolio/btp`, `godzyken.github.io/portefolio/demo-btp`) tout en facilitant l'ajout de futures landing pages.

### Date

2026-03-24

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

Accepted

## ADR-006

### Decision

Mise en place d'un système de **Prerender statique des routes** pour le SEO de Flutter Web.

### Reason

Flutter Web produit par défaut une SPA avec un unique `index.html`. Pour permettre aux robots d'indexation (Googlebot) d'indexer correctement les pages profondes (`/projets`, `/experiences`, `/contact`, `/about`) avec des balises meta title/description dédiées sur GitHub Pages, un script post-build (`prerender_web.py`) génère des sous-dossiers statiques contenant des `index.html` pré-rendus.

### Date

2026-03-24

### Status

Accepted
