# Plan de Transfert et de Sécurisation des Actifs

## 1. Introduction
Ce plan détaille les étapes méthodologiques pour transférer l'administration, la propriété et la charge financière des services au client, garantissant une transition fluide et sans interruption de service.

---

## 2. Phase A : Sécurisation (Pré-requis)
*Objectif : S'assurer qu'aucun actif ne peut être perdu avant le début des opérations de transfert.*

1. **Sauvegarde complète de la base de données Supabase :**
   - Export SQL complet (schéma + données) via le dashboard Supabase ou `pg_dump`.
   - Sauvegarde des Edge Functions (`send-recovery`, `insert-portfolio-lead`) et des migrations (`supabase/migrations/`).
2. **Archivage du code source :**
   - Clonage local et archivage sécurisé du dépôt GitHub (`portefolio`).
3. **Export de la zone DNS Cloudflare :**
   - Téléchargement du fichier de configuration Bind/DNS.
4. **Vérification des accès documentés :**
   - Listage des identifiants et des rôles actuels.

---

## 3. Phase B : Transfert des Comptes et Infrastructures
*Objectif : Transférer la propriété légale et technique au client.*

### 3.1. Supabase Cloud
1. Le client crée un compte sur [supabase.com](https://supabase.com).
2. Le développeur invite le compte du client en tant qu'**Owner** (Propriétaire) de l'organisation Supabase.
3. Le client ajoute son propre moyen de paiement (CB) sur l'organisation.
4. Le développeur se retire des rôles administratifs après validation du client.

### 3.2. Cloudflare & Nom de Domaine (`emap-82.fr`)
1. Le client crée un compte Cloudflare.
2. Transfert ou partage de la gestion de la zone DNS vers le compte du client.
3. Vérification que les enregistrements A/CNAME pointent correctement vers l'hébergement (GitHub Pages / Netlify).

### 3.3. Brevo (E-mailing)
1. Le client crée un compte Brevo.
2. Configuration des enregistrements DNS (SPF, DKIM, DMARC) sur Cloudflare pour le domaine `emap-82.fr`.
3. Génération d'une nouvelle clé API Brevo pour le client et mise à jour des secrets dans Supabase Edge Functions.

### 3.4. GitHub / Dépôt Source & CI/CD
1. Le client crée une organisation ou un compte personnel sur GitHub.
2. Transfert de la propriété du dépôt (`Transfer ownership`) vers le compte du client, ou création d'un fork miroir validé.
3. Reconfiguration des Secrets GitHub (`SUPABASE_URL`, `SUPABASE_ANON_KEY`, etc.) dans le nouveau dépôt.

---

## 4. Phase C : Validation et Tests
*Objectif : S'ériger contre toute régression après transfert.*

- [ ] **Test de l'application Web :** Chargement correct de l'interface Flutter Web.
- [ ] **Test de la base de données :** Connexion Supabase effective, affichage des données dynamiques.
- [ ] **Test des Edge Functions :** Soumission de formulaire avec Turnstile et enregistrement du lead.
- [ ] **Test d'authentification & E-mails :** Réinitialisation de mot de passe admin et réception de l'e-mail via Brevo.
- [ ] **Test SSL & DNS :** Validité du certificat HTTPS et absence d'erreur de résolution.

---

## 5. Phase D : Désengagement Financier du Développeur
*Objectif : Clore l'implication financière personnelle.*

1. Suppression des cartes bancaires personnelles du développeur sur tous les services tiers.
2. Confirmation écrite par le client de la bonne réception et de l'autonomie opérationnelle de son infrastructure.
3. Signature d'un PV de fin de transition technique.
