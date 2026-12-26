# Analyse des Risques et Plan de Résilience (EMAP-82 / Portfolio)

## 1. Méthodologie d'Évaluation
Les risques sont classés selon quatre niveaux de criticité :
- **CRITIQUE :** Risque de perte de données, compromission majeure ou indisponibilité totale de la solution.
- **ÉLEVÉ :** Interruption probable d'une fonctionnalité métier essentielle (e-mails, authentification, formulaires).
- **MODÉRÉ :** Dégradation partielle de l'expérience utilisateur ou des services secondaires.
- **FAIBLE :** Impact limité ou cosmétique.

---

## 2. Matrice des Risques

### Risque 1 : Arrêt ou suspension des abonnements personnels du développeur (Supabase / Cloudflare / Brevo)
- **Niveau :** **CRITIQUE**
- **Scénario :** En raison de retards de paiement, le développeur suspend ou résilie ses abonnements payants ou cartes bancaires personnelles rattachés aux comptes cloud (Supabase Pro, Cloudflare, Brevo).
- **Cause :** Concentration de la facturation sur les moyens de paiement du prestataire et non du client final.
- **Conséquences :** 
  - Suspension de la base de données PostgreSQL (accès refusé, application hors service).
  - Coupure des Edge Functions et des e-mails transactionnels (impossibilité de se connecter ou de recevoir les leads).
  - Expiration ou blocage du domaine ou des services DNS.
- **Mesures préventives :** 
  - Réaliser un inventaire complet (fait dans cet audit).
  - Mettre en place les comptes de facturation au nom du client (voir Plan de Transfert).
- **Procédure de récupération :** 
  - Migration immédiate des projets vers les organisations facturables du client.
  - Restauration des bases de données à partir des derniers dumps réguliers.

### Risque 2 : Perte d'accès aux clés maîtresses et secrets (Supabase Service Role, Brevo API Key)
- **Niveau :** **CRITIQUE**
- **Scénario :** Impossibilité pour le client de modifier les configurations ou d'administrer les services si le développeur coupe l'accès aux comptes personnels.
- **Cause :** Comptes enregistrés sur des e-mails personnels du développeur sans accès partagé.
- **Conséquences :** Blocage total de la gouvernance informatique de la solution par le client.
- **Mesures préventives :** 
  - Inviter les administrateurs du client en tant qu'`Owner` / `Administrator` sur chaque plateforme (Supabase, Cloudflare, GitHub, Brevo).
- **Procédure de récupération :** 
  - Utilisation des procédures de récupération de propriété des comptes auprès des supports éditeurs (GitHub, Supabase, Cloudflare) avec justificatifs de propriété du domaine `emap-82.fr`.

### Risque 3 : Coupure des e-mails transactionnels (Brevo / Edge Functions)
- **Niveau :** **ÉLEVÉ**
- **Scénario :** Les e-mails de réinitialisation de mot de passe ou de notification ne parviennent plus aux utilisateurs/admins.
- **Cause :** Quota Brevo dépassé, clé API révoquée ou domaine expéditeur non vérifié sur le nouveau compte Brevo.
- **Conséquences :** Blocage des administrateurs ne pouvant plus réinitialiser leur mot de passe.
- **Mesures préventives :** 
  - Documenter la configuration SMTP et les enregistrements DNS SPF/DKIM/DMARC.
- **Procédure de récupération :** 
  - Regénérer une clé API Brevo et mettre à jour le secret correspondant dans Supabase Edge Functions.

### Risque 4 : Dysfonctionnement du DNS ou du Certificat SSL
- **Niveau :** **ÉLEVÉ**
- **Scénario :** Erreur de redirection, site inaccessible (`ERR_NAME_NOT_RESOLVED` ou `ERR_CERT_COMMON_NAME_INVALID`).
- **Cause :** Modification ou expiration des enregistrements DNS sur Cloudflare ou transfert de registrar mal orchestré.
- **Conséquences :** Indisponibilité publique du site web.
- **Mesures préventives :** 
  - Exporter la zone DNS complète avant toute manipulation.
- **Procédure de récupération :** 
  - Restaurer les enregistrements DNS d'origine via l'export de zone Cloudflare.

---

## 3. Simulation d'un Arrêt de Facturation (Impacts)

| Service | Si non payé / suspendu | Délai avant coupure effective | Impact métier |
|---|---|---|---|
| **Supabase** | Passage en mode Free ou suspension | 7 à 30 jours après échéance | Perte des accès DB, rejet des requêtes API |
| **Cloudflare** | Rétrogradation plan Free (DNS reste actif) | Variable | Perte des règles WAF avancées, le DNS de base reste fonctionnel |
| **Brevo** | Blocage de l'API d'envoi d'e-mails | Immédiat en cas de dépassement / non-paiement | Échec des envois de mots de passe et alertes |
| **GitHub / GitHub Pages** | Aucun coût (gratuit) | N/A | Aucun |
