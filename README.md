# Bionomia - Site E-commerce Beaute Marine

Site e-commerce premium pour les produits de beaute au collagene marin Bionomia, avec analyse IA de la peau integree.

## A propos du projet

Bionomia propose une gamme de complements alimentaires au collagene marin premium. Ce site offre :

- **E-commerce** : Presentation et vente des produits Bionomia
- **Analyse IA gratuite** : Analyse de la peau en 60 secondes avec recommandations personnalisees
- **Newsletter** : Inscription avec code promo de bienvenue
- **Responsive** : Design adaptatif pour tous les appareils

## Technologies Utilisees

### Frontend
- **React 18** avec TypeScript
- **Vite** pour le build ultra-rapide
- **TailwindCSS** pour le styling
- **React Router** pour la navigation
- **Lucide React** pour les icones SVG

### Backend
- **Supabase** pour la base de donnees PostgreSQL
- **Edge Functions** pour la logique serveur (Deno)
- **OpenRouter API** pour l'analyse IA (Claude 3.5 Sonnet)
- **Resend API** pour l'envoi d'emails transactionnels

## Prerequis

Avant de commencer, assurez-vous d'avoir :

- **Node.js** 18+ et **pnpm** installe
- Un compte **Supabase** (gratuit sur [supabase.com](https://supabase.com))
- Un compte **Resend** pour les emails (gratuit sur [resend.com](https://resend.com))
- Un compte **OpenRouter** pour l'IA (sur [openrouter.ai](https://openrouter.ai))
- Un compte **Vercel** pour le deploiement (gratuit sur [vercel.com](https://vercel.com))

## Installation Locale

### 1. Cloner le projet

```bash
git clone <votre-repo-url>
cd bionomia-site
```

### 2. Installer les dependances

```bash
pnpm install
```

### 3. Configuration des variables d'environnement

Copiez le fichier `.env.example` en `.env.local` :

```bash
cp .env.example .env.local
```

Editez `.env.local` avec vos vraies valeurs :

```env
VITE_SUPABASE_URL=https://votre-projet.supabase.co
VITE_SUPABASE_ANON_KEY=votre-cle-anon-publique
```

**Pour obtenir vos cles Supabase :**
1. Allez sur [https://supabase.com/dashboard](https://supabase.com/dashboard)
2. Selectionnez votre projet
3. Allez dans **Settings > API**
4. Copiez **Project URL** et **anon public key**

### 4. Demarrer le serveur de developpement

```bash
pnpm dev
```

Le site sera accessible sur [http://localhost:5173](http://localhost:5173)

## Configuration Backend Supabase

### Base de donnees

Les tables suivantes sont deja creees automatiquement :

**newsletter_subscribers**
- Stocke les abonnes a la newsletter
- Champs : `id`, `email`, `subscribed_at`, `source`, `is_active`

**ai_analyses**
- Suit les analyses IA quotidiennes (limite 2/jour/email)
- Champs : `id`, `email`, `analysis_date`, `analysis_count`, `last_analysis_at`

### Edge Functions

Deux Edge Functions sont deployees :

1. **ai-skin-analysis** : Analyse IA + envoi email resultats
2. **newsletter-subscribe** : Inscription newsletter + email bienvenue

**Configuration des secrets Supabase :**

Les Edge Functions ont besoin de ces secrets (a configurer dans Supabase Dashboard) :

```bash
# Dans Supabase Dashboard > Project Settings > Edge Functions > Secrets
OPENROUTER_API_KEY=sk-or-v1-xxxxx
RESEND_API_KEY=re_xxxxx
```

**Comment configurer les secrets :**
1. Allez sur [https://supabase.com/dashboard](https://supabase.com/dashboard)
2. Selectionnez votre projet
3. **Project Settings > Edge Functions**
4. Cliquez sur **Add secret**
5. Ajoutez `OPENROUTER_API_KEY` avec votre cle OpenRouter
6. Ajoutez `RESEND_API_KEY` avec votre cle Resend

**Obtenir les cles API :**

- **OpenRouter** : [https://openrouter.ai/keys](https://openrouter.ai/keys) (credit $5 offert)
- **Resend** : [https://resend.com/api-keys](https://resend.com/api-keys) (100 emails/jour gratuit)

## Deploiement sur Vercel

### Methode 1 : Via l'interface Vercel (recommande)

1. **Pusher le code sur GitHub**
   ```bash
   git add .
   git commit -m "Initial commit"
   git push origin main
   ```

2. **Connecter a Vercel**
   - Allez sur [vercel.com](https://vercel.com)
   - Cliquez sur **New Project**
   - Importez votre repo GitHub
   - Vercel detecte automatiquement Vite

3. **Configurer les variables d'environnement**
   - Dans les parametres du projet sur Vercel
   - Allez dans **Settings > Environment Variables**
   - Ajoutez :
     - `VITE_SUPABASE_URL` = votre URL Supabase
     - `VITE_SUPABASE_ANON_KEY` = votre cle anon Supabase

4. **Deployer**
   - Cliquez sur **Deploy**
   - Vercel build et deploie automatiquement
   - Votre site est en ligne en 2-3 minutes !

### Methode 2 : Via la CLI Vercel

```bash
# Installer Vercel CLI
npm i -g vercel

# Deployer
vercel

# Suivez les instructions interactives
```

## Structure du Projet

```
bionomia-site/
├── public/              # Assets statiques (images, videos)
├── src/
│   ├── components/      # Composants React reutilisables
│   │   ├── layout/      # Header, Footer, etc.
│   │   └── ui/          # Composants UI generiques
│   ├── pages/           # Pages de l'application
│   │   ├── HomePage.tsx
│   │   ├── AnalyseIAPage.tsx
│   │   ├── ProductPage.tsx
│   │   └── ...
│   ├── lib/             # Utilitaires et configuration
│   │   ├── supabase.ts  # Client Supabase
│   │   └── utils.ts
│   ├── App.tsx          # Composant racine avec routage
│   └── main.tsx         # Point d'entree
├── supabase/
│   └── functions/       # Edge Functions
│       ├── ai-skin-analysis/
│       └── newsletter-subscribe/
├── .env.example         # Template des variables d'environnement
├── vercel.json          # Configuration Vercel
└── README.md
```

## Scripts Disponibles

```bash
# Developpement
pnpm dev              # Demarre le serveur de dev

# Build
pnpm build            # Build pour la production
pnpm preview          # Previsualise le build

# Autres
pnpm lint             # Linter le code
pnpm clean            # Nettoie node_modules et reinstalle
```

## Fonctionnalites Principales

### 1. Analyse IA de la Peau

- Upload photo (JPG, PNG, WebP, max 5MB)
- Analyse via Claude 3.5 Sonnet (OpenRouter)
- Email avec resultats detailles
- Limite : 2 analyses/jour/email
- Code promo exclusif dans l'email

### 2. Newsletter

- Formulaire dans le footer
- Email de bienvenue automatique
- Code promo BIENVENUE15 (-15%)
- Gestion des doublons

### 3. E-commerce

- Presentation des produits
- Liens vers Amazon
- Design premium et professionnel

## Securite

- **Cles API** : Stockees uniquement dans les secrets Supabase (cote serveur)
- **RLS** : Row Level Security active sur toutes les tables
- **CORS** : Configure correctement dans les Edge Functions
- **Validation** : Email et fichiers valides cote client ET serveur

## Support et Contact

Pour toute question ou probleme :

- **Email** : contact@bionomia.bio
- **Instagram** : [@bionomia.bio](https://instagram.com/bionomia.bio)
- **Facebook** : [Bionomia](https://facebook.com/bionomia.bio)

## Licence

© 2025 Bionomia. Tous droits reserves.

---

**Developpe avec passion pour votre beaute naturelle**
