# 🚀 GUIDA RAPIDA: Deploy su Render

## 📋 Cosa serve:

1. ✅ Account GitHub (gratis)
2. ✅ Account Render.com (gratis)
3. ✅ 10 minuti di tempo

---

## STEP 1: Crea Repository GitHub

### 1.1 Crea il repository su GitHub
1. Vai su https://github.com/new
2. Nome repository: `linux-auth-api` (o come preferisci)
3. **Private** o **Public** (scegli tu)
4. **NON** aggiungere README, .gitignore, license (li hai già)
5. Click **"Create repository"**

### 1.2 Pusha il codice su GitHub

Apri il terminale nella cartella del progetto e esegui:

```bash
cd c:\Users\admin\Downloads\apikey-auth-demo

git init
git add .
git commit -m "Initial commit - LINUX Auth System"
git branch -M main
git remote add origin https://github.com/TUO_USERNAME/linux-auth-api.git
git push -u origin main
```

⚠️ **IMPORTANTE**: Sostituisci `TUO_USERNAME` con il tuo username GitHub!

Se non hai Git installato:
- Scarica da: https://git-scm.com/download/win
- Oppure usa GitHub Desktop: https://desktop.github.com

---

## STEP 2: Deploy su Render

### 2.1 Crea account Render
1. Vai su https://render.com
2. Click **"Get Started"**
3. Registrati con GitHub (consigliato) o email

### 2.2 Crea Web Service
1. Nella dashboard Render, click **"New +"**
2. Seleziona **"Web Service"**
3. Click **"Connect account"** per connettere GitHub
4. Autorizza Render ad accedere ai tuoi repository
5. Trova e seleziona il repository `linux-auth-api`
6. Click **"Connect"**

### 2.3 Configura il servizio

Render rileverà automaticamente `render.yaml` e configurerà tutto! ✨

**Se chiede conferma, usa questi valori:**
- **Name**: `linux-auth-api` (o come preferisci)
- **Region**: `Frankfurt` (o il più vicino a te)
- **Branch**: `main`
- **Runtime**: `Node`
- **Build Command**: `npm install` (già configurato)
- **Start Command**: `npm start` (già configurato)
- **Instance Type**: `Free`

### 2.4 Aggiungi Persistent Disk

⚠️ **IMPORTANTE** per salvare il database SQLite!

1. Scrolla fino a **"Disks"**
2. Click **"Add Disk"**
3. Configura:
   - **Name**: `sqlite-data`
   - **Mount Path**: `/opt/render/project/src`
   - **Size**: `1 GB`
4. Click **"Save"**

### 2.5 Deploy!

Click sul bottone **"Create Web Service"** 🚀

Render ora:
- ✅ Scarica il codice da GitHub
- ✅ Installa le dipendenze (`npm install`)
- ✅ Crea il disco persistente
- ✅ Avvia il server
- ✅ Assegna un URL pubblico con HTTPS

⏳ **Tempo stimato**: 5-10 minuti

---

## STEP 3: Testa il Server

### 3.1 Ottieni il tuo URL

Dopo il deploy, vedrai l'URL nella parte alta:
```
https://linux-auth-api.onrender.com
```

### 3.2 Accedi all'Admin Panel

Apri nel browser:
```
https://linux-auth-api.onrender.com/admin.html
```

**Login:**
- Username: `admin`
- Password: `admin`

⚠️ **CAMBIA SUBITO LA PASSWORD!**

### 3.3 Genera una API Key di test

1. Nell'admin panel:
   - **Expiry Days**: 30
   - **Max Uses**: 999999
   - **Count**: 1
   - **Custom Part**: TEST-001
2. Click **"Generate Keys"**
3. Copia la key generata (es: `SUPERNOVA-TEST-001`)

### 3.4 Testa con cURL (opzionale)

Apri PowerShell e testa:

```powershell
$headers = @{
    "x-api-key" = "SUPERNOVA-TEST-001"
    "x-hwid" = "TEST-HWID-12345"
    "Content-Type" = "application/json"
}

Invoke-RestMethod -Uri "https://linux-auth-api.onrender.com/api/validate-key" `
    -Method Post -Headers $headers
```

Risposta attesa:
```json
{
  "ok": true,
  "user": { ... },
  "key": { ... }
}
```

✅ **FUNZIONA!**

---

## 🎉 COMPLETO!

Il tuo sistema di autenticazione è LIVE!

### 📝 Salva questi URL:

- **Admin Panel**: `https://linux-auth-api.onrender.com/admin.html`
- **API Endpoint**: `https://linux-auth-api.onrender.com/api/validate-key`
- **Render Dashboard**: https://dashboard.render.com

### 🔄 Auto-Deploy

Ogni volta che pusherai codice su GitHub, Render farà automaticamente il re-deploy! 🎉

---

## ⚙️ CONFIGURAZIONE AVANZATA

### Cambia Password Admin

1. Vai su `db.js`
2. Trova la funzione `ensureAdminUser()`
3. Cambia `'admin'` con la tua password
4. Elimina `data.sqlite` (sarà ricreato)
5. Pusha su GitHub per re-deploy

### Cambia Session Secret

1. Vai su `index.js`
2. Trova: `secret: 'dev-secret-change-me'`
3. Cambia con una stringa random lunga
4. Pusha su GitHub

### Monitoraggio

Nella Render Dashboard puoi:
- ✅ Vedere i logs in tempo reale
- ✅ Riavviare il servizio
- ✅ Vedere metriche (CPU, memoria, traffico)
- ✅ Configurare notifiche

---

## 🐛 TROUBLESHOOTING

### "Server is sleeping"
- È normale sul piano free
- Il server dorme dopo 15 min di inattività
- Si risveglia in ~1 minuto al primo login

**Soluzione**: Usa un servizio di ping (uptimerobot.com)

### "Build failed"
1. Controlla i logs su Render
2. Verifica che `package.json` sia corretto
3. Assicurati che `node_modules` sia in `.gitignore`

### Database non si salva
1. Verifica che il disco sia montato correttamente
2. Vai su Render Dashboard → Service → Disks
3. Controlla che `Mount Path` sia `/opt/render/project/src`

### Git non riconosce i comandi
1. Scarica Git: https://git-scm.com/download/win
2. Installa
3. Riavvia il terminale
4. Riprova i comandi

---

## 📞 Supporto

- **Render Docs**: https://render.com/docs
- **Render Community**: https://community.render.com

---

## ✅ CHECKLIST FINALE

- [ ] Repository creato su GitHub
- [ ] Codice pushato su GitHub
- [ ] Account Render creato
- [ ] Web Service creato su Render
- [ ] Persistent Disk configurato
- [ ] Deploy completato con successo
- [ ] Admin panel accessibile
- [ ] Password admin cambiata
- [ ] API key di test generata e funzionante
- [ ] URL salvato per integrare nel client

🎊 **CONGRATULAZIONI! Il tuo sistema è hostato e pronto per l'uso!**
