# Suivi d'Avancement — Refonte Godzyken

- **Branche active** : `feature/refonte-positionnement`
- **Dernière mise à jour** : 2027-01-01

## Tableau synthétique des missions

| Mission | Intitulé | État | Validation requise | Observations |
| :---: | :--- | :---: | :---: | :--- |
| **M0** | Audit de l'existant | ✅ Terminée | Validée | 6 arbitrages confirmés par l'utilisateur |
| **M1** | Architecture éditoriale et commerciale | ✅ Terminée | Validée | Dossier `docs/refonte/` validé et committé + `.ai/` mis à jour |
| **M2** | Navigation, socle & Accueil | ✅ Terminée | Validée & committée | Commit `24e7e70` — Navbar 7 entrées, Drawer mobile, `FadeTransition`, Home refondue |
| **M3** | Expertises & 7 Offres (« Sur devis ») | ✅ Terminée | Validée & committée | Commit `d67b16c` — `/expertises` + `/offres` (7 offres Sur devis) |
| **M4** | Méthodologie & collaboration client | ✅ Terminée | Validée & committée | Commit `0c3764a` — `/methodologie` (7 phases, implication client) |
| **M5** | Réalisations & études de cas | ✅ Terminée | Validée & committée | Commit `74ade1f` — `/realisations` + fiches 13 rubriques, EMAP-82 anonymisé, KPI simulés purgés, `Egote Live` & `Compta4me` exclus |
| **M6** | À propos (`/a-propos`) | ✅ Terminée | Validée & committée | Commit `746c474` — `assets/data/about.json`, `/a-propos` (7 étapes + 7 compétences), retrait `97%` |
| **M7** | Contact, Diagnostic & RGPD | ✅ Terminée | Validée & committée | Formulaire B2B + `?type=...` + Turnstile + RGPD + retrait `33600000000` + `/legal` sans double AppBar |
| **M8** | QA, SEO, Performance & Déploiement | ✅ Terminée | Validée | SEO (OpenGraph, JSON-LD, sitemap, prerender_web.py), nettoyage code mort, build release Web vert (29/29 tests) |

## Points de vigilance / Actions hors périmètre automatique

- [x] **Déplacement de `docs/audit_infrastructure/`** : déplacé vers `C:\Users\soufi\StudioProjects\emap_services\docs\audit_infrastructure`.
- [ ] **Nettoyage des références internes** : vérifier si `supabase/functions/send-recovery/index.ts` et les fichiers `.artifacts/` contiennent encore des références EMAP-82 / Compta4me à isoler.
- [ ] **Assets AVIF** : 456 `.webp` actuellement, 0 `.avif` ; planifier la conversion Squoosh sur les images effectivement utilisées en Mission 8.
- [ ] **Branche Git** : travail isolé sur `feature/refonte-positionnement` ; aucune fusion ou push forcé sans autorisation explicite.

## Journal des décisions prises

- **2027-01-01** : Audit M0 validé. Arbitrages actés : anonymisation EMAP-82, masquage `Egote Live` et `Compta4me`, reclassement `Egote Services` et `bat_track_v1` en « En développement » sans KPI simulés, tarification 100 % « Sur devis » avec `/admin` conservé, simplification `/contact` + `/diagnostic` (`/avatar` discret, FAB retiré), création de `feature/refonte-positionnement`.
