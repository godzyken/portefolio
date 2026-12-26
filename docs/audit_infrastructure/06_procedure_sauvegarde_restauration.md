# Procédure de Sauvegarde et de Restauration

## 1. Objectif
Fournir une procédure claire et reproductible pour sauvegarder l'ensemble des données critiques de la solution et permettre leur restauration en cas d'incident majeur.

---

## 2. Sauvegarde de la Base de Données Supabase

### 2.1. Via le Dashboard Supabase
1. Se connecter au dashboard Supabase (`Project Settings > Database > Backup`).
2. Cliquer sur **"Download backup"** (sauvegarde logique SQL).
3. Conserver le fichier `.sql` dans un espace sécurisé et chiffré.

### 2.2. Via CLI Supabase / pg_dump (Recommandé)
```bash
# Connexion à la base de données distante
pg_dump -h db.<project-ref>.supabase.co -U postgres -d postgres -F c -b -v -f backup_emap_82_$(date +%Y%m%d).dump
```

---

## 3. Sauvegarde des Edge Functions et Migrations
Les codes sources des Edge Functions et des schémas SQL sont versionnés dans le dépôt Git du projet :
- Schémas SQL : `supabase/migrations/`
- Edge Functions : `supabase/functions/`

Assurez-vous que le dépôt local est synchronisé et poussé sur le dépôt distant.

---

## 4. Sauvegarde des Configurations DNS (Cloudflare)
1. Se connecter à Cloudflare.
2. Aller dans **DNS > Records**.
3. Cliquer sur **Advanced > Export DNS file**.
4. Sauvegarder le fichier `.txt` des enregistrements.

---

## 5. Procédure de Restauration en Cas de Sinistre

1. **Restauration de la Base de Données :**
   - Créer un nouveau projet Supabase.
   - Exécuter les migrations SQL présentes dans `supabase/migrations/`.
   - Restaurer les données à l'aide de la sauvegarde SQL (`psql` ou import via dashboard).
2. **Restauration des Secrets & Edge Functions :**
   - Déployer les fonctions à l'aide de Supabase CLI :
     ```bash
     supabase functions deploy send-recovery
     supabase functions deploy insert-portfolio-lead
     ```
   - Configurer les secrets d'environnement Supabase (`SUPABASE_URL`, `SUPABASE_SERVICE_ROLE_KEY`, `BREVO_API_KEY`, `TURNSTILE_SECRET_KEY`).
3. **Restauration du Front-end :**
   - Lancer un nouveau pipeline de déploiement via GitHub Actions après mise à jour des Secrets du dépôt GitHub.
