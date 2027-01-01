# Suivi d'Avancement — Refonte Godzyken

- **Branche active** : `feature/refonte-positionnement`
- **Dernière mise à jour** : 2027-01-01

## Tableau synthétique des missions

| Mission | Intitulé | État | Validation requise | Observations |
| :---: | :--- | :---: | :---: | :--- |
| **M0** | Audit de l'existant | ✅ Terminée | Validée | 6 arbitrages confirmés par l'utilisateur |
| **M1** | Architecture éditoriale et commerciale | ✅ Terminée | Validée | Dossier `docs/refonte/` validé et committé + `.ai/` mis à jour |
| **M2** | Navigation, socle & Accueil | ✅ Terminée | Validée & committée | Commit `24e7e70` — Navbar 7 entrées, Drawer mobile, `FadeTransition`, Home refondue |
| **M3** | Expertises & 7 Offres (« Sur devis ») | ✅ Terminée | En revue (avant M4) | `/expertises` + `/offres` (7 offres, 9 rubriques, 100 % Sur devis, garde-fous AMOA/Archi/IA, `/admin` préservé), 13/13 tests verts |
| **M4** | Méthodologie & collaboration client | ⬜ À faire | Oui | 7 phases + encadré pédagogique AMOA |
| **M5** | Réalisations & études de cas | ⬜ À faire | Oui | Anonymisation EMAP-82, retrait KPI simulés, exclusion Egote Live & Compta4me |
| **M6** | À propos (`/a-propos`) | ⬜ À faire | Oui | Récit cohérent, retrait `97%` |
| **M7** | Contact, Diagnostic & RGPD | ⬜ À faire | Oui | Formulaire B2B + Turnstile + `/legal` |
| **M8** | QA, SEO, Performance & Déploiement | ⬜ À faire | Oui | Build Web + tests + SEO |

## Points de vigilance / Actions hors périmètre automatique

- [x] **Déplacement de `docs/audit_infrastructure/`** : déplacé vers `C:\Users\soufi\StudioProjects\emap_services\docs\audit_infrastructure`.
- [ ] **Nettoyage des références internes** : vérifier si `supabase/functions/send-recovery/index.ts` et les fichiers `.artifacts/` contiennent encore des références EMAP-82 / Compta4me à isoler.
- [ ] **Assets AVIF** : 456 `.webp` actuellement, 0 `.avif` ; planifier la conversion Squoosh sur les images effectivement utilisées en Mission 8.
- [ ] **Branche Git** : travail isolé sur `feature/refonte-positionnement` ; aucune fusion ou push forcé sans autorisation explicite.

## Journal des décisions prises

- **2027-01-01** : Audit M0 validé. Arbitrages actés : anonymisation EMAP-82, masquage `Egote Live` et `Compta4me`, reclassement `Egote Services` et `bat_track_v1` en « En développement » sans KPI simulés, tarification 100 % « Sur devis » avec `/admin` conservé, simplification `/contact` + `/diagnostic` (`/avatar` discret, FAB retiré), création de `feature/refonte-positionnement`.
