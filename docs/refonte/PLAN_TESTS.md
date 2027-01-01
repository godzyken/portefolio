# Plan de Tests & Contrôles Qualité — Refonte Godzyken

- **Statut** : Cadre de validation (Mission 1 → appliqué progressivement et clôturé en Mission 8)

---

## 1. Contrôles automatisés obligatoires

```bash
dart format --output=none --set-exit-if-changed lib/ test/
flutter analyze
flutter test
flutter build web --release
```

---

## 2. Tests fonctionnels & de non-régression

- [ ] **Navigation principale** : les 7 pages (`Accueil`, `Expertises`, `Offres`, `Méthodologie`, `Réalisations`, `À propos`, `Contact`) sont accessibles depuis la navbar desktop (`>= 1024 px`) et le drawer mobile (`< 1024 px`).
- [ ] **Redirections de compatibilité** : `/projects` → `/realisations`, `/tarifs/:id` → `/offres/:id`, `/start-project` et `/project-wizard` → parcours cible (`/contact` ou `/diagnostic`).
- [ ] **Parcours Offres → Contact** : le clic CTA sur une offre pré-sélectionne le type de projet sur `/contact?type=...`.
- [ ] **Parcours Accueil (9 étapes)** : chaque étape cliquable affiche son détail sans erreur ni débordement.
- [ ] **Diagnostic** : chargement des questions, calcul du score, affichage du résultat, envoi éventuel et retour vers `/contact`.
- [ ] **Avatar IA** : accessible depuis le lien discret du footer ; absent du FAB sur l'accueil.
- [ ] **Back-office `/admin`** : login, Turnstile, authentification Supabase et tableau de bord toujours fonctionnels.
- [ ] **Formulaire de contact** :
  - Validation des champs obligatoires (Nom, E-mail valide, Description, Consentement RGPD).
  - Protection anti-spam Turnstile active lorsque `TURNSTILE_SITE_KEY` est configurée.
  - Confirmation claire après soumission et gestion d'erreur réseau propre.
  - Aucun faux numéro WhatsApp (`33600000000`) appelé.

---

## 3. Contrôles de conformité éditoriale & confidentialité

- [ ] **Zéro tarif public** : recherche globale dans les écrans publics (`€`, `TJM`, `4 500`, `9 000`, `15 000`, `portage`) — aucun montant exposé hors `/admin`.
- [ ] **Zéro `business_plan.json` exposé** : retrait des imports et de l'asset public.
- [ ] **Anonymisation EMAP-82** : recherche insensible à la casse dans `lib/`, `assets/`, `web/` pour `emap`, `emap-82`, `alveges.mass` (hors archives internes non exposées).
- [ ] **Exclusion `Egote Live` et `Compta4me`** : aucune occurrence dans les vues/données publiques.
- [ ] **Probité des réalisations** : aucun KPI simulé/projeté (`120+ clients`, `ROI 210%`, `1114%`, `97% Satisfaction`, `+90%`) ; `Egote Services` et `BatTrack` clairement badgés **« En développement »**.
- [ ] **Coordonnées** : aucune adresse postale, téléphone ou email inventé.

---

## 4. Tests responsive & accessibilité

- [ ] Mobile (`375 × 812`) : pas d'overflow, drawer utilisable, boutons >= 44 px, formulaire lisible.
- [ ] Tablette (`768 × 1024`) : grille adaptée, hiérarchie claire.
- [ ] Desktop (`1280 × 720` et `1920 × 1080`) : largeur de lecture maîtrisée, navbar horizontale lisible.
- [ ] Accessibilité : contrastes lisibles, libellés sémantiques sur les boutons/icônes, focus clavier formulaire.
- [ ] Double AppBar : vérifier qu'aucune page dans `ShellRoute` (`/legal`, `/diagnostic`, `/offres`, etc.) n'affiche deux AppBars.

---

## 5. Contrôles SEO & sécurité Web

- [ ] Balises `<title>`, `<meta name="description">`, `og:*` (`property=`), `twitter:*`, JSON-LD cohérents avec Godzyken.
- [ ] `prerender_web.py` génère toutes les pages publiques sans erreur Python.
- [ ] `sitemap.xml` aligné avec les routes réelles et la stratégie d'URL.
- [ ] `robots.txt` valide.
- [ ] CSP revue et documentée dans `web/index.html`.
- [ ] Absence de `showPerformanceOverlay: true` dans `lib/app.dart`.
