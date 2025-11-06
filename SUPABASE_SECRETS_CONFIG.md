# Configuration des Secrets Supabase

Ce guide explique comment configurer les secrets necessaires pour les Edge Functions.

## Secrets Requis

Les Edge Functions Bionomia necessitent deux secrets :

1. **OPENROUTER_API_KEY** : Pour l'analyse IA avec Claude 3.5 Sonnet
2. **RESEND_API_KEY** : Pour l'envoi d'emails transactionnels

## Obtenir les Cles API

### OpenRouter API Key

1. Allez sur [https://openrouter.ai](https://openrouter.ai)
2. Connectez-vous ou creez un compte
3. Allez dans **Keys** (menu gauche)
4. Cliquez sur **Create Key**
5. Donnez un nom : `Bionomia`
6. Copiez la cle (format : `sk-or-v1-xxxxx`)

**Credit gratuit** : $5 offerts pour tester (~1500 analyses)

**Cout** : ~$0.003 par analyse d'image avec Claude 3.5 Sonnet

### Resend API Key

1. Allez sur [https://resend.com](https://resend.com)
2. Creez un compte (gratuit)
3. Allez dans **API Keys**
4. Cliquez sur **Create API Key**
5. Donnez un nom : `Bionomia`
6. Permissions : **Full Access** ou **Sending Access**
7. Copiez la cle (format : `re_xxxxx`)

**Plan gratuit** : 100 emails/jour, 3000 emails/mois

## Configurer dans Supabase

### Via le Dashboard (Recommande)

1. Allez sur [https://supabase.com/dashboard](https://supabase.com/dashboard)
2. Selectionnez votre projet Bionomia
3. **Project Settings** > **Edge Functions**
4. Section **Secrets**

**Ajouter OPENROUTER_API_KEY :**
- Cliquez sur **Add secret**
- Name : `OPENROUTER_API_KEY`
- Value : Votre cle OpenRouter
- Cliquez sur **Save**

**Ajouter RESEND_API_KEY :**
- Cliquez sur **Add secret**
- Name : `RESEND_API_KEY`
- Value : Votre cle Resend
- Cliquez sur **Save**

### Via la CLI Supabase (Alternative)

```bash
# Installer Supabase CLI
npm install -g supabase

# Se connecter
supabase login

# Lier le projet
supabase link --project-ref votre-project-id

# Definir les secrets
supabase secrets set OPENROUTER_API_KEY=sk-or-v1-xxxxx
supabase secrets set RESEND_API_KEY=re_xxxxx

# Verifier
supabase secrets list
```

## Verifier la Configuration

### Test via le Dashboard

1. Supabase Dashboard > **Edge Functions**
2. Selectionnez `ai-skin-analysis`
3. Cliquez sur **Invoke Function**
4. Testez avec un payload minimal

### Test via l'Application

1. Allez sur votre site deploye
2. Testez une analyse IA complete
3. Verifiez que l'email est recu
4. Verifiez les logs : **Edge Functions** > `ai-skin-analysis` > **Logs**

## Securite

### Bonnes Pratiques

- ✅ **NE JAMAIS** committer les cles dans Git
- ✅ **NE JAMAIS** exposer les cles dans le frontend
- ✅ Les cles sont stockees de maniere securisee par Supabase
- ✅ Accessibles uniquement via `Deno.env.get()` dans les Edge Functions
- ✅ Rotez les cles regulierement (tous les 6 mois)

### Rotation des Cles

Si une cle est compromise :

1. **OpenRouter** : Revoquez l'ancienne cle, creez-en une nouvelle
2. **Resend** : Supprimez l'ancienne cle, creez-en une nouvelle
3. Mettez a jour le secret Supabase immediatement
4. Les Edge Functions utilisent automatiquement la nouvelle cle

## Monitoring

### OpenRouter

Dashboard > **Activity** :
- Nombre de requetes
- Cout total
- Credits restants

### Resend

Dashboard > **Activity** :
- Emails envoyes
- Taux de delivrabilite
- Erreurs d'envoi

## Troubleshooting

### Erreur : "OPENROUTER_API_KEY manquante"

**Solution** :
1. Verifiez que le secret existe : Supabase Dashboard > Edge Functions > Secrets
2. Verifiez l'orthographe exacte : `OPENROUTER_API_KEY` (sensible a la casse)
3. Re-deployez l'Edge Function si necessaire

### Erreur : "RESEND_API_KEY manquante"

**Solution** :
1. Verifiez que le secret existe
2. Verifiez l'orthographe exacte : `RESEND_API_KEY`
3. Re-deployez l'Edge Function

### Emails non recus

**Causes possibles** :
1. Cle Resend invalide
2. Quota Resend depasse
3. Email en spam

**Solution** :
1. Verifiez Resend Dashboard > Activity
2. Verifiez les logs Resend
3. Verifiez le spam

### Credits OpenRouter epuises

**Solution** :
1. Allez sur OpenRouter Dashboard > Credits
2. Ajoutez des credits via carte bancaire
3. Minimum : $5

## Support

- **Supabase** : [https://supabase.com/docs/guides/functions/secrets](https://supabase.com/docs/guides/functions/secrets)
- **OpenRouter** : [https://openrouter.ai/docs](https://openrouter.ai/docs)
- **Resend** : [https://resend.com/docs](https://resend.com/docs)
