# Audit du Module d'Intelligence Artificielle Conversationnelle (IA Commerciale)

## 1. Introduction
Ce document présente l'audit technique, fonctionnel, commercial et de continuité du module d'intelligence artificielle conversationnelle intégré dans la solution EMAP-82 / Portfolio. L'assistant virtuel conversationnel (Avatar / Agent IA) sert de canal d'interaction immersif pour qualifier les visiteurs et les orienter vers les offres.

---

## 2. A. Identification Technique

- **Fournisseur du modèle IA :** OpenAI
- **API utilisée :** OpenAI Chat Completions API (`https://api.openai.com/v1/chat/completions`)
- **Modèle configuré :** `gpt-4o-mini` (choisi pour son excellent compromis entre vitesse d'exécution, pertinence contextuelle et coût ultra-faible).
- **Emplacement des clés API :** 
  - Injectée via variable d'environnement au build/runtime (`OPENAI_API_KEY`).
  - Gérée dans le pipeline CI/CD GitHub Actions (`.github/workflows/deploy.yml`) sous forme de Secret GitHub.
- **Paramètres d'appel :**
  - `temperature`: `0.7` (équilibre entre créativité et rigueur technique).
  - `max_tokens`: `1000` (contrôle de la longueur des réponses).
- **Prompts Système & Règles Métier :**
  - Contexte global dynamique construit par `AvatarContextBuilder`.
  - Adaptation dynamique de la profondeur technique (`_buildDepthInstructions`) en fonction des scores d'engagement par pilier technologique (`TechPillar`).
- **Coûts potentiels par conversation :**
  - Modèle `gpt-4o-mini` : ~0,15 $ par million de tokens d'entrée et ~0,60 $ par million de tokens de sortie.
  - Coût estimé par conversation standard (5-10 échanges) : inférieur à **0,002 $**.
- **Dépendances externes :** Compte OpenAI personnel du développeur et carte bancaire associée.

---

## 3. B. Analyse Fonctionnelle (Parcours Conversationnel)

Le parcours utilisateur de l'assistant IA est structuré comme suit :

1. **Arrivée du visiteur :** Affichage de l'avatar et du panneau de chat dans l'application Flutter Web (`AvatarScreen`, `AvatarChatPanel`).
2. **Déclenchement :** L'utilisateur saisit sa requête ou clique sur un prompt prédéfini.
3. **Classification & Engagement :** `AvatarChatNotifier` analyse le message et incrémente l'engagement sur les piliers techniques concernés (`TechPillar`).
4. **Génération du contexte :** Injection du profil professionnel, des projets et des directives de profondeur technique.
5. **Appel API :** `AvatarChatService` interroge l'API OpenAI `gpt-4o-mini` avec l'historique de la conversation.
6. **Synthèse vocale & Affichage :** Restitution textuelle et synthèse vocale optionnelle (`VoiceService`).
7. **Qualification et Capture de Lead :** 
   - Lorsque le seuil d'engagement est atteint (`engagement.isQualified`), le système propose automatiquement une capture de lead par e-mail (`_offerLeadCapture`).
   - Transmission des informations de contact vers le système (formulaires / Supabase).

---

## 4. C. Analyse Commerciale

### Contribution à la conversion :
- **Réduction des frictions :** Permet au visiteur d'obtenir des réponses instantanées sur les compétences, les tarifs ou les réalisations sans parcourir tout le site.
- **Disponibilité 24/7 :** Accueil des prospects en dehors des horaires ouvrés.
- **Qualification automatique :** Évaluation de l'intérêt technique du visiteur (ex: niveau débutant vs expert) et orientation ciblée vers une prise de rendez-vous ou un devis.

### Métriques d'efficacité (KPIs à instrumenter) :
- Conversations démarrées / terminées.
- Nombre de messages par session.
- Taux de déclenchement de la qualification de lead.
- Nombre de demandes de contact ou de rendez-vous transmises.
- Taux d'abandon de conversation.

*(Note : Aucune performance chiffrée n'est affirmée à ce stade en l'absence de télémétrie centralisée en production).*

---

## 5. D. Risques et Continuité

- **Indisponibilité de l'API OpenAI :** 
  - *Comportement :* En cas d'absence de clé ou d'erreur HTTP 500/429, le service retourne un message de repli gracieux (`"Désolé, ma connexion au réseau neuronal est interrompue..."`).
  - *Solution de repli :* Le visiteur conserve un accès total aux formulaires de contact classiques, aux liens directs et au canal de chat de secours (`Tawk.to` ou e-mail direct).
- **Risque de dépassement budgétaire :** 
  - Faible compte tenu de la légèreté du modèle `gpt-4o-mini`, mais nécessite un plafond de dépenses (`Hard Limit`) configuré sur le compte OpenAI.
- **Protection des données personnelles (RGPD) :** 
  - Les prompts ne transmettent pas de données nominatives sensibles, uniquement le contexte public du portfolio et les messages de la session. Aucune conservation non consentie en base tiers en dehors du lead form validé.
- **Risque d'hallucination :** 
  - Encadré par les directives strictes du prompt système (interdiction d'inventer des expériences non présentes dans les données sources).

---

## 6. E. Transfert et Autonomie

Pour que l'assistant IA devienne un outil maîtrisé par le client sans charge financière pour le développeur :

1. **Propriété du compte :** Le client doit ouvrir son propre compte sur [platform.openai.com](https://platform.openai.com).
2. **Plafonds de consommation :** Configurer une limite de budget mensuel (ex: 10 $ / mois) dans les paramètres de facturation OpenAI pour éliminer tout risque de dépassement.
3. **Rotation de la clé API :** Générer une nouvelle `OPENAI_API_KEY` sur le compte du client et la renseigner dans les Secrets GitHub de son dépôt.
4. **Indépendance commerciale :** Le parcours commercial reste pleinement fonctionnel via les formulaires et agendas même si l'IA est désactivée ou déconnectée.

---

## 7. F. Cartographie des Dépendances IA

```mermaid
graph TD
    UIClient["Client Web (Flutter)"] -->|Message + Score| ChatNotifier["AvatarChatNotifier"]
    ChatNotifier -->|Contexte + Historique| ChatService["AvatarChatService"]
    ChatService -->|Requête HTTPS POST| OpenAIAPI["OpenAI API (gpt-4o-mini)"]
    OpenAIAPI -->|Réponse générée| ChatService
    ChatService -->|Affichage / Synthèse Vocale| UIClient
    ChatNotifier -->|Seuil atteint| LeadCapture["Formulaire de Capture de Lead"]
    LeadCapture -->|Transmission| Supabase["Supabase / E-mail"]
```
