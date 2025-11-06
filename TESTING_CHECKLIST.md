# Checklist de Tests - Bionomia

Liste de verification complete pour tester toutes les fonctionnalites avant la mise en production.

## Tests Pre-deploiement

### Configuration

- [ ] Fichier `.env.local` configure avec les bonnes valeurs Supabase
- [ ] Secrets Supabase configures (`OPENROUTER_API_KEY`, `RESEND_API_KEY`)
- [ ] Edge Functions deployees et actives
- [ ] Tables de base de donnees creees (`newsletter_subscribers`, `ai_analyses`)
- [ ] Politiques RLS activees sur toutes les tables

### Build Local

- [ ] `pnpm install` s'execute sans erreur
- [ ] `pnpm build` s'execute sans erreur
- [ ] `pnpm preview` affiche le site correctement
- [ ] Aucune erreur dans la console browser

---

## Tests Fonctionnels

### Page d'accueil

- [ ] Le site se charge rapidement (<3 secondes)
- [ ] Toutes les images sont visibles
- [ ] Les videos se lisent correctement
- [ ] Navigation fluide entre les sections
- [ ] Les boutons CTA sont cliquables
- [ ] Les liens vers les produits fonctionnent

### Navigation

- [ ] Le header est fixe en haut lors du scroll
- [ ] Tous les liens du menu fonctionnent
- [ ] Le logo redirige vers l'accueil
- [ ] Pas de page 404 sur les routes principales

### Page Analyse IA

#### Etape 1 : Email

- [ ] Le formulaire email s'affiche correctement
- [ ] Validation : email vide refuse
- [ ] Validation : email sans @ refuse
- [ ] Email valide permet de passer a l'etape suivante
- [ ] Message de consentement newsletter visible

#### Etape 2 : Upload Photo

- [ ] Zone de drop/upload visible et claire
- [ ] Click sur la zone ouvre le selecteur de fichier
- [ ] Upload JPG fonctionne
- [ ] Upload PNG fonctionne
- [ ] Upload WebP fonctionne
- [ ] Fichier >5MB refuse avec message d'erreur
- [ ] Format non supporte (PDF, GIF) refuse
- [ ] Preview de l'image s'affiche apres upload
- [ ] Bouton "Changer de photo" fonctionne
- [ ] Bouton "Analyser ma peau" devient actif

#### Etape 3 : Analyse

- [ ] Spinner/loader s'affiche pendant l'analyse
- [ ] Message personnalise : "Votre peau merite notre attention..."
- [ ] Message : "Patience, nos experts analysent..."
- [ ] Pas de freeze de l'interface (max 30 secondes)

#### Etape 4 : Resultats

- [ ] Score global affiche (cercle anime)
- [ ] Type de peau affiche
- [ ] 4 scores detailles affiches (Hydratation, Signes age, Eclat, Texture)
- [ ] Barres de progression animees
- [ ] Routine matin/soir affichee
- [ ] Recommandations personnalisees affichees
- [ ] Produit Bionomia recommande affiche
- [ ] Prix et code promo visibles
- [ ] Bouton "Commander" fonctionne (lien Amazon)
- [ ] Disclaimer medical present et visible
- [ ] Bouton "Faire une nouvelle analyse" fonctionne

#### Tests Limites

- [ ] **Test 1** : Faire une analyse, verifier email recu
- [ ] **Test 2** : Refaire une analyse avec le meme email (doit fonctionner)
- [ ] **Test 3** : Essayer une 3eme analyse le meme jour
  - [ ] Message d'erreur : "Vous avez utilise vos 2 analyses quotidiennes..."
  - [ ] Bouton "Analyser" desactive
- [ ] **Test 4** : Le lendemain, le meme email peut refaire 2 analyses

#### Tests Emails (Analyse IA)

- [ ] Email recu dans les 2 minutes
- [ ] Email bien formate (HTML)
- [ ] Header violet Bionomia present
- [ ] Score global affiche
- [ ] Scores detailles avec barres de progression
- [ ] Recommandations personnalisees
- [ ] Produit recommande avec image
- [ ] Prix et code promo ANALYSE10 present
- [ ] Bouton "Commander" cliquable (lien Amazon)
- [ ] Footer avec liens reseaux sociaux
- [ ] Disclaimer medical present

#### Tests Erreurs

- [ ] Sans connexion internet : message d'erreur approprie
- [ ] Photo trop petite (<800x600) : message d'erreur
- [ ] Erreur serveur (500) : message "Petit souci technique..."
- [ ] Limite quotidienne atteinte : message specifique
- [ ] Bouton "Reessayer" apparait apres 10 secondes

### Page Produit

- [ ] Page se charge correctement
- [ ] Images produits visibles
- [ ] Description complete
- [ ] Prix affiche
- [ ] Bouton "Acheter sur Amazon" fonctionne
- [ ] Avis clients affiches (si applicable)
- [ ] Ingredients listes
- [ ] Conseils d'utilisation visibles

### Footer Newsletter

#### Inscription

- [ ] Formulaire newsletter visible dans le footer
- [ ] Placeholder "Votre email" present
- [ ] Email vide : refuse avec message d'erreur
- [ ] Email invalide : refuse avec message d'erreur
- [ ] Email valide : inscription reussie
- [ ] Message de succes : "Merci ! Vous recevrez bientot nos conseils..."
- [ ] Bouton desactive pendant l'envoi
- [ ] Icone loading pendant le traitement

#### Tests Doublons

- [ ] Reinscrire le meme email : message "Deja inscrit"
- [ ] Pas d'erreur technique

#### Tests Emails (Newsletter)

- [ ] Email de bienvenue recu dans les 2 minutes
- [ ] Email bien formate (HTML)
- [ ] Header violet Bionomia present
- [ ] Message de bienvenue chaleureux
- [ ] Code promo BIENVENUE15 present et visible
- [ ] Description de la trilogie beaute marine
- [ ] Bouton "Decouvrir nos Produits" cliquable
- [ ] Section analyse IA avec lien
- [ ] Footer avec liens reseaux sociaux
- [ ] Lien "Se desabonner" present

### Base de Donnees

#### Table newsletter_subscribers

- [ ] Email inscrit via newsletter apparait avec source = 'newsletter'
- [ ] Email inscrit via analyse IA apparait avec source = 'ai_analysis'
- [ ] `subscribed_at` est la date/heure actuelle
- [ ] `is_active` est true par defaut

#### Table ai_analyses

- [ ] Premiere analyse : `analysis_count` = 1
- [ ] Deuxieme analyse : `analysis_count` = 2
- [ ] `analysis_date` est la date du jour
- [ ] `last_analysis_at` est mise a jour
- [ ] Pas de doublon (email + date = unique)

---

## Tests Responsive

### Mobile (320px - 768px)

- [ ] Header adapte (burger menu si applicable)
- [ ] Hero section lisible
- [ ] Images bien dimensionnees
- [ ] Formulaires utilisables (pas de zoom)
- [ ] Boutons assez grands pour etre cliques
- [ ] Texte lisible sans zoom
- [ ] Videos responsive
- [ ] Footer empile verticalement
- [ ] Analyse IA : formulaire confortable sur mobile

### Tablet (768px - 1024px)

- [ ] Layout adapte (grille 2 colonnes)
- [ ] Navigation confortable
- [ ] Images bien proportionnees
- [ ] Analyse IA : interface optimale

### Desktop (>1024px)

- [ ] Layout complet (grille 3-4 colonnes)
- [ ] Espacement genereux
- [ ] Images haute qualite
- [ ] Hover effects fonctionnels

---

## Tests Performance

### Vitesse

- [ ] First Contentful Paint <2 secondes
- [ ] Time to Interactive <4 secondes
- [ ] Largest Contentful Paint <3 secondes
- [ ] Total page size <5 MB

### SEO

- [ ] Balises `<title>` presentes sur chaque page
- [ ] Meta descriptions presentes
- [ ] Images ont des attributs `alt`
- [ ] Structure HTML semantique (h1, h2, etc.)
- [ ] Sitemap.xml present (si applicable)

### Accessibilite

- [ ] Navigation au clavier possible
- [ ] Contraste texte/fond suffisant
- [ ] Focus visible sur les elements interactifs
- [ ] Formulaires avec labels explicites
- [ ] Messages d'erreur clairs

---

## Tests Navigateurs

### Chrome/Edge

- [ ] Affichage correct
- [ ] Toutes fonctionnalites operationnelles
- [ ] Console sans erreur

### Firefox

- [ ] Affichage correct
- [ ] Toutes fonctionnalites operationnelles
- [ ] Console sans erreur

### Safari (Mac/iOS)

- [ ] Affichage correct
- [ ] Toutes fonctionnalites operationnelles
- [ ] Console sans erreur

---

## Tests Post-deploiement (Production)

### Vercel

- [ ] Build reussi sans erreur
- [ ] Deployment termine avec succes
- [ ] URL de production accessible
- [ ] Variables d'environnement correctement configurees
- [ ] Pas d'erreur 500 dans les logs Vercel

### Supabase

- [ ] Edge Functions actives (status: ACTIVE)
- [ ] Logs Edge Functions sans erreur
- [ ] Base de donnees accessible
- [ ] RLS policies appliquees

### Services Externes

- [ ] OpenRouter : requetes executees avec succes
- [ ] Resend : emails envoyes et delivres
- [ ] Amazon : liens produits fonctionnels

---

## Tests de Charge (Optionnel)

### Simulation Trafic

- [ ] 10 utilisateurs simultanees : site stable
- [ ] 50 analyses simultanees : reponse <30s
- [ ] 100 inscriptions newsletter simultanees : aucune perte

---

## Checklist Finale Avant Production

- [ ] Tous les tests ci-dessus passes
- [ ] Pas d'erreur dans les logs Vercel
- [ ] Pas d'erreur dans les logs Supabase Edge Functions
- [ ] Credits OpenRouter suffisants
- [ ] Quota Resend suffisant
- [ ] Backup de la base de donnees effectue
- [ ] Documentation a jour (README, DEPLOYMENT_GUIDE)
- [ ] Equipe informee du deploiement
- [ ] Plan de rollback prepare (si probleme)

---

## En cas d'Erreur Critique

### Procedure de Rollback

1. **Vercel** : Redeployer la version precedente (Deployments > Previous > Redeploy)
2. **Supabase** : Restaurer backup de la base de donnees
3. **Communiquer** : Informer les utilisateurs si applicable

### Support Prioritaire

- **Emails non recus** : Verifier Resend Activity et logs
- **Analyses echouees** : Verifier OpenRouter credits et logs Supabase
- **Erreur 500** : Verifier logs Edge Functions et secrets

---

**Tests effectues le** : [Date]

**Testeur** : [Nom]

**Statut** : ✅ VALIDE / ❌ ECHEC / ⚠️ ATTENTION

**Notes supplementaires** :
_[Ajouter ici toute observation importante]_
