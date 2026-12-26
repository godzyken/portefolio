# Cartographie de l'Architecture Technique (EMAP-82 / Portfolio)

## 1. Vue d'ensemble de l'Architecture

La solution repose sur une architecture moderne découplée (Jamstack / Client-Serverless), combinant un client lourd Web compilé depuis Flutter, un backend as a service (Supabase) et des services tiers spécialisés (Brevo pour l'e-mailing, Cloudflare pour la sécurité et le DNS).

```mermaid
graph TD
    User["Utilisateur / Client (Navigateur Web)"] -->|HTTPS / TLS| Cloudflare["Cloudflare (DNS & SSL)"]
    Cloudflare -->|Domaine emap-82.fr| GitHubPages["GitHub Pages (Hébergement Statique)"]
    
    subgraph "Client Flutter Web"
        UI["Interface Flutter (Riverpod)"]
        Turnstile["Cloudflare Turnstile (Anti-bot)"]
    end

    User --> UI
    UI -->|Requêtes REST / Realtime| Supabase["Supabase Cloud (BaaS)"]
    
    subgraph "Supabase Backend"
        DB[(PostgreSQL DB)]
        Auth["Supabase Auth"]
        EF1["Edge Function: insert-portfolio-lead"]
        EF2["Edge Function: send-recovery"]
    end

    UI -->|Lead / Formulaire + Token Turnstile| EF1
    EF1 -->|Vérification Secret| TurnstileAPI["Cloudflare Turnstile Verify API"]
    EF1 -->|INSERT| DB
    
    UI -->|Demande Reset MDP Admin| EF2
    EF2 -->|Génération lien Admin| Auth
    EF2 -->|API REST /v3/smtp/email| Brevo["Brevo (SMTP / Transactionnel)"]
    Brevo -->|E-mail au destinataire| Mailbox["Boîte e-mail client / admin"]
```

---

## 2. Flux de Données et Sécurité

### 2.1. Authentification & Administration
- L'authentification des administrateurs s'appuie sur **Supabase Auth** (avec support potentiel de Google Sign-In via GCC).
- La réinitialisation des mots de passe passe par l'Edge Function `send-recovery`, garantissant que les clés SMTP maîtresses (Brevo) ne sont jamais exposées côté client Flutter.

### 2.2. Soumission de Formulaires & Protection Anti-Bot
- Les formulaires de contact ou de diagnostic intègrent **Cloudflare Turnstile**.
- Le jeton Turnstile est validé de manière sécurisée côté serveur dans l'Edge Function `insert-portfolio-lead` avant toute insertion en base de données (`portfolio_diagnostic_leads`), évitant les injections de spam.

### 2.3. CI/CD et Déploiement
- Tout `push` sur la branche `main` du dépôt GitHub déclenche le workflow `.github/workflows/deploy.yml`.
- Le pipeline installe Flutter, exécute le script de génération d'assets, injecte les secrets de production (`--dart-define`), compile l'application en mode release Web et déploie l'artefact sur GitHub Pages.
