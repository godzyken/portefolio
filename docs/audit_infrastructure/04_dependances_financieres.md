# Analyse des Dépendances Financières et Budgétaires

## 1. Contexte Financier
Actuellement, l'infrastructure technique et les abonnements SaaS nécessaires au fonctionnement de la solution EMAP-82 / Portfolio sont préfinancés et gérés sur les deniers personnels du développeur. Le client présente des retards de portage financier importants, rendant cette situation intenable pour le prestataire.

L'objectif de cette section est de lister précisément les coûts récurrents, les abonnements nécessaires, et d'établir la ventilation financière incombant au client.

---

## 2. Inventaire des Coûts et Abonnements

| Service / Fournisseur | Type de Plan Actuel | Coût Mensuel / Annuel Estimé | Responsable du Financement Actuel | Responsable Cible (Client) |
|---|---|---|---|---|
| **Hébergement Web (GitHub Pages)** | Gratuit | 0 € / mois | Développeur | Client |
| **Contrôle de Version & CI/CD (GitHub)** | Free / Team | 0 € / mois | Développeur | Client |
| **Base de données & BaaS (Supabase)** | Free tier ou Pro | 0 € à ~25 $ / mois | Développeur (CB personnelle) | **Client** |
| **DNS, SSL & Sécurité (Cloudflare)** | Free / Pro | 0 € à ~20 $ / mois | Développeur / Client | **Client** |
| **E-mails Transactionnels (Brevo)** | Free / Starter | 0 € à ~19 € / mois | Développeur (CB personnelle) | **Client** |
| **Nom de Domaine (`emap-82.fr`)** | Registrar externe | ~10 € / an | Client (À CONFIRMER) | **Client** |
| **Outils tiers (EmailJS / OpenAI / etc.)** | Free / Pay-as-you-go | Variable (0 à 15 € / mois) | Développeur | Client |

---

## 3. Recommandations Budgétaires pour le Client
Pour assurer une exploitation pérenne, le client doit prévoir un budget technologique mensuel minimal estimé entre **0 € (en mode gratuit/free tiers)** et **45 € à 60 € / mois** en cas de montée en charge (plans Pro Supabase, Brevo Starter, etc.).

### Modalités de refacturation ou d'autonomie :
1. **Autonomie financière directe :** Le client renseigne sa propre carte bancaire sur les comptes Supabase, Cloudflare et Brevo.
2. **Forfait de maintenance et d'infrastructure :** Si le client souhaite déléguer la gestion, un contrat de maintenance incluant la refacturation des abonnements réels doit être formalisé.
