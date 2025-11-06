# Guide de Deploiement Bionomia

Guide detaille etape par etape pour deployer le site Bionomia en production.

## Vue d'ensemble

Le deploiement complet necessite :
1. Configuration des services externes (Resend, OpenRouter)
2. Configuration des secrets Supabase
3. Deploiement du code sur Vercel
4. Tests de validation

**Duree estimee** : 30-45 minutes

---

## Etape 1 : Creer un compte Resend

Resend permet d'envoyer les emails transactionnels (analyses IA, newsletter).

### 1.1 Inscription

1. Allez sur [https://resend.com](https://resend.com)
2. Cliquez sur **Sign Up**
3. Creez un compte (gratuit, 100 emails/jour inclus)
4. Validez votre email

### 1.2 Obtenir la cle API

1. Connectez-vous a votre dashboard Resend
2. Allez dans **API Keys** (menu gauche)
3. Cliquez sur **Create API Key**
4. Donnez un nom : `Bionomia Production`
5. Permissions : **Full Access** (recommande) ou **Sending Access** (minimum)
6. Cliquez sur **Create**
7. **IMPORTANT** : Copiez immediatement la cle (format : `re_xxxxx`)
8. Stockez-la en securite (vous ne pourrez plus la voir)

### 1.3 Configurer le domaine d'envoi (optionnel)

Par defaut, les emails sont envoyes depuis `onboarding@resend.dev`. Pour utiliser votre propre domaine :

1. Dans Resend Dashboard, allez dans **Domains**
2. Cliquez sur **Add Domain**
3. Entrez votre domaine : `bionomia.bio`
4. Suivez les instructions pour configurer les DNS (SPF, DKIM, DMARC)
5. Attendez la verification (quelques heures max)

**Note** : Pour tester rapidement, utilisez le domaine par defaut.

---

## Etape 2 : Creer un compte OpenRouter

OpenRouter donne acces aux meilleurs modeles d'IA (Claude, GPT-4, etc.).

### 2.1 Inscription

1. Allez sur [https://openrouter.ai](https://openrouter.ai)
2. Cliquez sur **Sign In** (en haut a droite)
3. Connectez-vous via Google, GitHub ou email
4. Acceptez les conditions

### 2.2 Obtenir des credits

OpenRouter offre **$5 de credit gratuit** pour tester :

1. Dans le dashboard, allez dans **Credits**
2. Le credit gratuit est automatiquement applique
3. Pour plus de credits : **Add Credits** (via carte bancaire)

**Cout approximatif** :
- Claude 3.5 Sonnet : ~$0.003 par analyse d'image
- Avec $5, vous pouvez faire ~1500 analyses

### 2.3 Obtenir la cle API

1. Dans le dashboard OpenRouter, allez dans **Keys**
2. Cliquez sur **Create Key**
3. Donnez un nom : `Bionomia Production`
4. Cliquez sur **Create**
5. Copiez la cle (format : `sk-or-v1-xxxxx`)
6. Stockez-la en securite

---

## Etape 3 : Configurer les secrets Supabase

Les Edge Functions ont besoin des cles API pour fonctionner.

### 3.1 Acceder aux parametres

1. Allez sur [https://supabase.com/dashboard](https://supabase.com/dashboard)
2. Selectionnez votre projet Bionomia
3. Allez dans **Project Settings** (icone engrenage en bas a gauche)
4. Cliquez sur **Edge Functions** dans le menu

### 3.2 Ajouter les secrets

Ajoutez ces deux secrets un par un :

**Secret 1 : OPENROUTER_API_KEY**
1. Cliquez sur **Add secret**
2. Name : `OPENROUTER_API_KEY`
3. Value : Collez votre cle OpenRouter (`sk-or-v1-xxxxx`)
4. Cliquez sur **Save**

**Secret 2 : RESEND_API_KEY**
1. Cliquez sur **Add secret**
2. Name : `RESEND_API_KEY`
3. Value : Collez votre cle Resend (`re_xxxxx`)
4. Cliquez sur **Save**

### 3.3 Verifier les secrets

1. Les secrets apparaissent dans la liste (valeurs masquees)
2. Vous pouvez les modifier/supprimer si besoin
3. Les Edge Functions peuvent maintenant y acceder via `Deno.env.get()`

---

## Etape 4 : Preparer le code pour GitHub

### 4.1 Initialiser Git (si pas encore fait)

```bash
cd bionomia-site
git init
```

### 4.2 Verifier le .gitignore

Assurez-vous que `.env` et `.env.local` sont bien ignores :

```bash
cat .gitignore | grep .env
```

Vous devriez voir :
```
.env
.env.local
.env.production
.env.development
```

### 4.3 Commit initial

```bash
git add .
git commit -m "Initial commit - Bionomia fullstack"
```

### 4.4 Creer un repo GitHub

1. Allez sur [https://github.com/new](https://github.com/new)
2. Nom du repo : `bionomia-site` (ou autre nom)
3. Visibilite : **Private** (recommande) ou Public
4. **Ne cochez rien** (pas de README, .gitignore, licence)
5. Cliquez sur **Create repository**

### 4.5 Pusher le code

```bash
git remote add origin https://github.com/votre-username/bionomia-site.git
git branch -M main
git push -u origin main
```

---

## Etape 5 : Deployer sur Vercel

### 5.1 Connecter GitHub a Vercel

1. Allez sur [https://vercel.com](https://vercel.com)
2. Cliquez sur **Sign Up** (ou **Log In**)
3. Choisissez **Continue with GitHub**
4. Autorisez Vercel a acceder a vos repos

### 5.2 Importer le projet

1. Sur le dashboard Vercel, cliquez sur **Add New > Project**
2. Selectionnez votre repo `bionomia-site`
3. Cliquez sur **Import**

### 5.3 Configurer le build

Vercel detecte automatiquement Vite. Verifiez :

- **Framework Preset** : Vite
- **Build Command** : `pnpm run build`
- **Output Directory** : `dist`
- **Install Command** : `pnpm install --prefer-offline`

**Laissez les valeurs par defaut, ne modifiez rien.**

### 5.4 Configurer les variables d'environnement

1. Cliquez sur **Environment Variables**
2. Ajoutez ces deux variables :

**Variable 1**
- **Name** : `VITE_SUPABASE_URL`
- **Value** : Votre URL Supabase (ex: `https://xxxxx.supabase.co`)
- **Environments** : Cochez **Production**, **Preview**, **Development**

**Variable 2**
- **Name** : `VITE_SUPABASE_ANON_KEY`
- **Value** : Votre cle anon Supabase (ex: `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...`)
- **Environments** : Cochez **Production**, **Preview**, **Development**

**Ou trouver ces valeurs ?**
- Supabase Dashboard > Settings > API
- Copiez **Project URL** et **anon public key**

### 5.5 Deployer

1. Cliquez sur **Deploy**
2. Vercel commence a builder (2-3 minutes)
3. Une fois termine, vous verrez **Congratulations!**
4. Cliquez sur **Visit** pour voir votre site en ligne

### 5.6 Configurer le domaine (optionnel)

Par defaut, Vercel donne une URL comme `bionomia-site.vercel.app`.

Pour utiliser votre propre domaine :

1. Dans les parametres du projet, allez dans **Domains**
2. Cliquez sur **Add Domain**
3. Entrez votre domaine : `bionomia.bio`
4. Suivez les instructions DNS
5. Attendez la verification (quelques minutes)

---

## Etape 6 : Tester le deploiement

### 6.1 Test manuel

Visitez votre site deploye et testez :

1. **Homepage** : Navigation fluide
2. **Analyse IA** : 
   - Entrez un email
   - Uploadez une photo
   - Verifiez que l'analyse fonctionne
   - Verifiez l'email recu
3. **Newsletter** :
   - Inscrivez-vous dans le footer
   - Verifiez l'email de bienvenue
4. **Responsive** : Testez sur mobile

### 6.2 Verifier les Edge Functions

1. Dans Supabase Dashboard, allez dans **Edge Functions**
2. Cliquez sur `ai-skin-analysis`
3. Regardez les **Logs** (doit etre vide si pas encore utilise)
4. Apres un test d'analyse, les logs doivent apparaitre

### 6.3 Verifier la base de donnees

1. Dans Supabase Dashboard, allez dans **Table Editor**
2. Verifiez la table `newsletter_subscribers` : votre email doit y etre
3. Verifiez la table `ai_analyses` : doit contenir une entree

---

## Etape 7 : Surveiller et optimiser

### 7.1 Monitoring Vercel

- **Analytics** : Vercel > Project > Analytics (trafic, performance)
- **Logs** : Vercel > Project > Logs (erreurs de build ou runtime)

### 7.2 Monitoring Supabase

- **Database** : Supabase > Table Editor (verifier les donnees)
- **Edge Functions** : Supabase > Edge Functions > Logs
- **Usage** : Supabase > Project Settings > Usage (quotas)

### 7.3 Monitoring Email (Resend)

- **Activity** : Resend > Activity (emails envoyes, delivres, ouverts)
- **Logs** : Resend > Logs (erreurs d'envoi)

### 7.4 Monitoring IA (OpenRouter)

- **Activity** : OpenRouter > Activity (requetes, couts)
- **Credits** : OpenRouter > Credits (solde restant)

---

## Troubleshooting

### Probleme : Edge Function retourne 500

**Cause** : Secrets Supabase mal configures

**Solution** :
1. Verifiez que les secrets existent (Supabase > Edge Functions)
2. Verifiez les noms exacts : `OPENROUTER_API_KEY` et `RESEND_API_KEY`
3. Re-deployez les fonctions si necessaire

### Probleme : Emails non recus

**Cause** : Cle Resend invalide ou domaine non verifie

**Solution** :
1. Verifiez la cle API dans les secrets Supabase
2. Verifiez les logs Resend (Activity)
3. Verifiez les spams

### Probleme : Analyse IA ne fonctionne pas

**Cause** : Cle OpenRouter invalide ou credits epuises

**Solution** :
1. Verifiez la cle API dans les secrets Supabase
2. Verifiez les credits OpenRouter (Dashboard > Credits)
3. Ajoutez des credits si necessaire

### Probleme : Build Vercel echoue

**Cause** : Dependances manquantes ou variables d'environnement incorrectes

**Solution** :
1. Verifiez les logs de build sur Vercel
2. Verifiez que `pnpm-lock.yaml` est commit
3. Verifiez les variables d'environnement

---

## Deploiements futurs

Une fois configure, les deploiements sont automatiques :

```bash
# Faire des modifications
git add .
git commit -m "Update: description"
git push

# Vercel deploie automatiquement en 2-3 minutes
```

Vous recevrez une notification par email a chaque deploiement.

---

## Ressources Utiles

- **Vercel Docs** : [https://vercel.com/docs](https://vercel.com/docs)
- **Supabase Docs** : [https://supabase.com/docs](https://supabase.com/docs)
- **Resend Docs** : [https://resend.com/docs](https://resend.com/docs)
- **OpenRouter Docs** : [https://openrouter.ai/docs](https://openrouter.ai/docs)

---

**Felicitations ! Votre site Bionomia est maintenant en production**
