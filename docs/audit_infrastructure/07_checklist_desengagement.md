# Checklist de Désengagement et de Passation

Cette checklist doit être validée étape par étape par le développeur et le client avant la clôture des engagements financiers personnels du développeur.

## 1. Inventaire & Documentation
- [ ] L'inventaire des services (`01_inventaire_services.md`) a été partagé et validé.
- [ ] La cartographie technique (`02_cartographie_architecture.md`) a été transmise.

## 2. Transfert des Droits & Comptes
- [ ] **Supabase :** Compte client configuré, invité en tant qu'`Owner`, moyen de paiement client renseigné.
- [ ] **Cloudflare / Domaine :** Accès propriétaire ou gestionnaire configuré sur le compte du client.
- [ ] **Brevo :** Compte client créé, clés API générées et intégrées.
- [ ] **GitHub :** Dépôt transféré ou accès administrateur accordé au client.

## 3. Validation Technique
- [ ] Déploiement réussi sur l'infrastructure cible (GitHub Pages / Netlify).
- [ ] Tests fonctionnels validés (Formulaires, Auth, E-mails).
- [ ] Absence d'erreurs dans les logs Supabase / GitHub Actions.

## 4. Désengagement Financier
- [ ] Suppression définitive de la carte bancaire personnelle du développeur sur tous les comptes.
- [ ] Signature du PV de passation de l'infrastructure.
