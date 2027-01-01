# Architecture du Contenu & Navigation — Godzyken

- **Statut** : Référence structurelle validée (Mission 1)
- **Branche** : `feature/refonte-positionnement`

---

## 1. Navigation principale (7 pages dans `MainScaffold`)

- **Desktop / Tablette large (`>= 1024 px`)** : barre de navigation horizontale persistante (plus de menu hamburger caché).
- **Mobile / Tablette étroite (`< 1024 px`)** : `Drawer` accessible depuis l'AppBar.
- **Transitions** : `FadeTransition` sobre (150–200 ms) — suppression du `rotateY` 3D de 600 ms.
- **Footer global** : présent sur toutes les pages publiques du `ShellRoute` (liens rapides + mentions légales + accès discret `/avatar` + trigger admin existant).

| # | Label | Route | Objectif principal | Cible prioritaire | CTA principal |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | **Accueil** | `/` | Faire comprendre immédiatement la valeur ajoutée Godzyken | Tous décideurs & prospects | `Présenter mon projet` → `/contact` |
| 2 | **Expertises** | `/expertises` | Montrer les 6 compétences comme une chaîne de valeur unifiée | Dirigeants, DSI/CTO, porteurs | `Voir les offres associées` → `/offres` |
| 3 | **Offres** | `/offres` (+ `/offres/:id`) | Permettre à un non-technicien de comprendre ce qu'il achète (« Sur devis ») | PME, artisans, associations, startups | `Demander un diagnostic` → `/diagnostic` ou `/contact?type=...` |
| 4 | **Méthodologie** | `/methodologie` | Expliquer les 7 phases et l'implication indispensable du client | Prospects en réflexion / cadrage | `Échanger sur votre besoin` → `/contact` |
| 5 | **Réalisations** | `/realisations` (+ `/realisations/:id`) | Démontrer la résolution de problèmes métier avec transparence sur le statut | Décideurs & pairs techniques | `Discuter d'un projet similaire` → `/contact` |
| 6 | **À propos** | `/a-propos` | Rendre cohérent le parcours (architecture/DAO → dev → AMOA → IA) | Recruteurs, clients, partenaires | `Me contacter` → `/contact` |
| 7 | **Contact** | `/contact` | Convertir en prise de contact qualifiée et protégée (Turnstile + RGPD) | Prospects chauds | Envoi du formulaire |

### Routes secondaires & compatibilité
- `/diagnostic` : **parcours complémentaire officiel** d'auto-évaluation / qualification légère (dans `MainScaffold`).
- `/avatar` : **outil discret secondaire** (lien depuis footer / pages dédiées ; **retrait du FAB permanent sur l'accueil**).
- `/experiences` : vue détaillée du parcours (accessible depuis `/a-propos`, sans concurrencer la navbar principale).
- `/legal` : mentions légales & confidentialité à jour (dans `MainScaffold`, sans double `AppBar`).
- `/projects` → redirection / alias vers `/realisations`.
- `/tarifs/:serviceId` → redirection vers `/offres/:serviceId` (sans prix exposés).
- `/start-project` et `/project-wizard` → **rationalisation / redirection** vers `/contact` ou `/diagnostic` (fin de la concurrence entre 4 tunnels).
- `/admin/*` : conservé intact (auth Supabase + Turnstile).

---

## 2. Architecture détaillée par page

### Page 1 : Accueil (`/`)
1. **Hero**
   - Titre : *« Votre projet numérique mérite une architecture, pas seulement du code. »*
   - Sous-titre : *« J'accompagne les organisations de l'analyse du besoin à la mise en production de solutions numériques adaptées à leurs réalités métier. »*
   - Bandeau : `AMOA · Architecture logicielle · Flutter · IA · Automatisation`
   - 2 CTAs uniquement : **Présenter mon projet** (`/contact`) et **Découvrir les expertises** (`/expertises`).
   - Suppression : avatar 3D intrusif en fond portrait, description `business_plan.json`, 4 boutons hétérogènes, FAB « Besoin d'aide ? », `AnimatedStatsSection` (`+90%`).
2. **Les problématiques auxquelles je réponds** : grille/cartes lisibles des 7 irritants concrets.
3. **Une approche globale (chaîne de 9 étapes cliquables)** :  
   `Besoin métier` → `Analyse` → `Cadrage` → `Conception` → `Architecture` → `Développement` → `Intégration` → `Validation` → `Exploitation`.  
   Un clic affiche le détail (objectif, livrable clé, lien vers l'offre/phase correspondante).
4. **Les 6 expertises** : synthèse orientée bénéfice métier + lien vers `/expertises`.
5. **Sélection de réalisations** : uniquement `Egote Services` (*En développement*), `BatTrack` (*En développement*) et l'étude de cas anonymisée BTP (*Étude de cas anonymisée*). Aucun KPI simulé, aucun `Egote Live`, aucun `Compta4me`.
6. **CTA final** : redirection simple vers `/contact` (et lien secondaire vers `/diagnostic`).

### Page 2 : Expertises (`/expertises`)
- Présentation visuelle de la **chaîne de valeur intégrée** (schéma de flux).
- 6 blocs détaillés : *Conseil AMOA, Architecture de solutions numériques, Développement applicatif Flutter, Intégration IA et automatisation, Pilotage et coordination de projet, Transformation digitale*.
- Pour chaque bloc : *enjeu métier, apport concret, livrables types, offres liées (`/offres/:id`), études de cas associées*.
- Suppression des jauges de niveau en % non démontrées (`level: 0.95` arbitraires).

### Page 3 : Offres (`/offres` et `/offres/:id`)
- Voir détail exhaustif dans [CATALOGUE_OFFRES.md](./CATALOGUE_OFFRES.md).
- Toutes les offres affichées **« Sur devis »** (zéro montant / zéro TJM / zéro portage public).
- Chaque offre inclut systématiquement les 9 rubriques contractuelles & pédagogiques.
- Liens entre offres (parcours recommandé : ex. Diagnostic → AMOA → Architecture → Développement / IA → Pilotage).

### Page 4 : Méthodologie (`/methodologie`)
- Les **7 phases** : Découverte, Diagnostic, Cadrage, Conception, Réalisation, Validation, Livraison et évolution.
- **Section dédiée : Implication du client** (8 responsabilités explicites : informations métier, validation des specs, contenus/ressources, tests, réponses de validation, recettes, remontée d'anomalies, validation des livrables).
- **Encadré pédagogique obligatoire** :  
  > *« Le développeur construit la solution. Le client valide qu'elle répond à son métier. L'AMOA organise cette convergence. »*
- Matrice simple des responsabilités par phase (*Client / Godzyken / Convergence AMOA*).

### Page 5 : Réalisations (`/realisations` et `/realisations/:id`)
- **Séparation visuelle obligatoire par statut** :
  1. Projets opérationnels *(aucun projet fictif ajouté si non validé)*
  2. En développement (`Egote Services`, `BatTrack`)
  3. Prototypes et démonstrateurs *(ex. projets techniques / Workshop si conservés)*
  4. Études de cas anonymisées *(ex. étude de cas BTP anonymisée — ex EMAP-82)*
- **Exclus** : `Egote Live`, `Compta4me`.
- **Structure obligatoire d'une fiche projet (13 champs)** :
  1. Nom du projet
  2. Secteur d'activité
  3. Contexte
  4. Problème initial
  5. Objectifs
  6. Analyse AMOA
  7. Architecture proposée
  8. Technologies utilisées
  9. Fonctionnalités développées
  10. Difficultés rencontrées
  11. État d'avancement (statut réel)
  12. Enseignements
  13. Perspectives

### Page 6 : À propos (`/a-propos`)
- Positionnement de pont entre enjeux métier et réalités techniques.
- Récit cohérent du parcours (non CV chronologique brut).
- Grille des 7 compétences transversales.
- Lien secondaire vers `/experiences` (frise détaillée).
- Suppression des stats codées en dur (`97% Satisfaction client`).

### Page 7 : Contact (`/contact`)
- Titre : *« Parlons de votre projet numérique. »*
- Sous-titre : *« Vous avez une problématique métier, une application à concevoir, un système à moderniser ou un projet intégrant l'intelligence artificielle ? Présentez votre besoin. Nous identifierons ensemble la meilleure approche. »*
- Champs du formulaire :
  - Nom (requis)
  - Entreprise (facultatif)
  - Adresse e-mail (requis, validation format)
  - Type de projet (liste : Diagnostic et cadrage, AMOA, Architecture logicielle, Développement Flutter, Intégration IA, Automatisation, Pilotage de projet, Autre demande — pré-remplissable via query param `?type=...`)
  - Description du besoin (requis)
  - Niveau d'avancement (liste : Idée, Cahier des charges en cours, Projet lancé / refonte, Besoin urgent)
  - Budget indicatif (facultatif, texte ou tranches neutres « À définir »)
  - Délai envisagé (facultatif)
  - Case à cocher consentement RGPD (requise, lien `/legal`)
- Sécurité : intégration `CloudflareTurnstile` si configuré + désactivation du faux fallback WhatsApp `'33600000000'`.
- Confirmation claire après envoi + zéro coordonnée inventée.

---

## 3. Architecture des données publiques (cible)

Abandon du couplage public à `assets/data/business_plan.json` et des deux schémas incompatibles dans `assets/data/expertise.json` :

- `assets/data/offers.json` — les 7 offres structurées (100 % « Sur devis », sans montants ni portage).
- `assets/data/methodology.json` — les 9 étapes de la Home + les 7 phases de mission + responsabilités client.
- `assets/data/expertises.json` — les 6 expertises de la chaîne de valeur (sans notes en % arbitraires).
- `assets/data/projects.json` — schéma unifié avec `status` (`operational`, `in_development`, `prototype`, `case_study_anonymized`), `hidden` / filtrage des projets non publiables, et 13 champs structurés (zéro KPI simulé).
- `assets/data/business_plan.json` — **retiré du bundle public** (`pubspec.yaml` / code front) ou conservé uniquement hors assets exposés.
- **Supabase** : la couche `/admin` et l'auth restent inchangées ; les fournisseurs publics (`portfolioServicesProvider`, etc.) ne doivent plus exposer ni montants, ni `portage_breakdown`, ni `market_comparison` côté visiteur.
