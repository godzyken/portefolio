# Inventaire des Services et Dépendances (EMAP-82 / Portfolio)

## 1. Introduction
Ce document présente l'inventaire exhaustif des services techniques, composants logiciels, infrastructures cloud et API tiers utilisés par la solution numérique (portefeuille/EMAP-82). L'objectif est d'identifier clairement chaque brique, son rôle, sa criticité, son mode de configuration et son statut d'administration/financement.

---

## 2. Table Récapitulative des Services

| Service | Fonction | Compte propriétaire | Financeur | Coût estimé | Criticité | Transférable |
|---|---|---|---|---|---|---|
| **Flutter Web** | Application front-end multiplateforme | Développeur (GitHub) | Développeur (Temps) | Gratuit | CRITIQUE | Oui (via dépôt) |
| **GitHub / GitHub Actions** | Hébergement du code source & CI/CD | Développeur (Personnel) | Développeur | Gratuit / GitHub Pro | ÉLEVÉ | Oui (Transfert ownership) |
| **GitHub Pages** | Hébergement statique de l'application Web | Développeur (GitHub) | Développeur | Gratuit | CRITIQUE | Oui |
| **Supabase Cloud** | Base de données PostgreSQL, Auth, Edge Functions | Développeur (Personnel) | Développeur | Gratuit / Pro (à confirmer) | CRITIQUE | Oui (Transfert d'orga) |
| **Cloudflare** | Gestion DNS, SSL/TLS, Sécurité & Turnstile | À CONFIRMER (Client/Développeur) | À CONFIRMER | Gratuit / Payant | CRITIQUE | Oui |
| **Brevo (ex-Sendinblue)** | Envoi d'e-mails transactionnels (Edge Functions) | À CONFIRMER | À CONFIRMER | Gratuit / Payant | ÉLEVÉ | Oui |
| **EmailJS** | Notifications de formulaires front-end | Développeur | Développeur | Gratuit / Payant | MODÉRÉ | Oui |
| **Google Cloud Console (GCC)** | OAuth / Google Sign-In (Admin) | Développeur | Développeur | Gratuit | ÉLEVÉ | Oui |
| **WakaTime API** | Statistiques de développement (portfolio) | Développeur | Développeur | Gratuit | FAIBLE | Non (Personnel) |
| **OpenAI API** | Fonctionnalités IA (le cas échéant) | Développeur | Développeur | À l'usage (Pay-as-you-go) | MODÉRÉ | Oui (Clé client) |

---

## 3. Détail par Composant

### 3.1. Front-end (Flutter Web)
- **Rôle :** Interface utilisateur interactive et responsive (Portfolio / EMAP-82).
- **Emplacement :** `/lib`, `web/`, `pubspec.yaml`.
- **Dépendances majeures :** `flutter_riverpod`, `supabase_flutter`, `go_router`, `cloudflare_turnstile`, `http`, `emailjs`.
- **Configuration :** Paramétré via `--dart-define` dans le workflow GitHub Actions (`.github/workflows/deploy.yml`).

### 3.2. Hébergement & CI/CD (GitHub / GitHub Pages)
- **Rôle :** Stockage du code source, contrôle de version, automatisation du build et déploiement continu.
- **Emplacement :** `.github/workflows/deploy.yml`.
- **Secrets GitHub associés :**
  - `SUPABASE_URL`, `SUPABASE_ANON_KEY`
  - `EMAILJS_SERVICE_ID`, `EMAILJS_TEMPLATE_ID`, `EMAILJS_PUBLIC_KEY`
  - `TURNSTILE_SITE_KEY`
  - `OPENAI_API_KEY`, `GCC_CLIENT_ID`, `WHATSAPP_PHONE`, `CV_ONEDRIVE_URL`

### 3.3. Backend & Base de Données (Supabase Cloud)
- **Rôle :** Stockage des données relationnelles, authentification des administrateurs, exécution de logique serveur (Edge Functions).
- **Edge Functions identifiées :**
  1. `send-recovery` : Gestion de la réinitialisation de mot de passe admin via Brevo.
  2. `insert-portfolio-lead` : Enregistrement sécurisé des leads après validation Cloudflare Turnstile.
- **Variables d'environnement / Secrets Supabase :**
  - `SUPABASE_URL`, `SUPABASE_SERVICE_ROLE_KEY`
  - `EMAP_BREVO_APIKEY` / `BREVO_API_KEY`
  - `TURNSTILE_SECRET_KEY`
  - `SENDER_EMAIL`

### 3.4. Sécurité & DNS (Cloudflare)
- **Rôle :** Résolution des noms de domaine, protection contre les bots (Cloudflare Turnstile), certificat SSL/TLS.
- **Implication :** Le domaine `emap-82.fr` pointe sur les infrastructures configurées via Cloudflare et/ou GitHub Pages / Netlify.

### 3.5. Messagerie & Emails Transactionnels (Brevo)
- **Rôle :** Envoi fiable des e-mails transactionnels (réinitialisation de mot de passe, alertes système) depuis les Edge Functions Supabase.
- **Expéditeur configuré :** `alveges.mass@emap-82.fr` ou équivalent.
