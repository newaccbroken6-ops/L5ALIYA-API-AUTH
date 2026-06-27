# ⚡ QUICK START - Test Immediato del Sistema Auth

## 🎯 Obiettivo
Testare il sistema di autenticazione PRIMA di fare il deploy online.

---

## 🚀 Step 1: Avvia il Server Locale (2 minuti)

### Windows PowerShell:
```powershell
cd C:\Users\admin\Downloads\apikey-auth-demo

# Installa dipendenze (solo la prima volta)
npm install

# Avvia server
npm start
```

✅ Dovresti vedere:
```
Server running on port 3000
```

---

## 🔐 Step 2: Login Admin (1 minuto)

1. Apri browser: `http://localhost:3000/login.html`
2. Login:
   - **Username**: `admin`
   - **Password**: `admin`
3. Click **Login**

✅ Vieni reindirizzato alla admin page

---

## 🔑 Step 3: Genera una Key Test (30 secondi)

Nel pannello admin:

1. **Expiry Days**: `30` (scade dopo 30 giorni)
2. **Max Uses**: `999999` (usi illimitati)
3. **Count**: `1` (genera 1 key)
4. **Custom Part**: `TEST-001`
5. Click **Generate Keys**

✅ Copia la key generata: `ContentalX-TEST-001`

---

## 🧪 Step 4: Testa la Key (1 minuto)

### Opzione A: Test con cURL (Consigliato)

**Windows PowerShell**:
```powershell
# Sostituisci HWID-TEST con qualsiasi valore
$headers = @{
    "x-api-key" = "ContentalX-TEST-001"
    "x-hwid" = "HWID-TEST-12345"
}

Invoke-RestMethod -Uri "http://localhost:3000/api/validate-key" -Method POST -Headers $headers
```

✅ **Risposta OK**:
```json
{
  "ok": true,
  "user": {
    "id": 1,
    "username": "admin"
  },
  "key": {
    "id": 1,
    "label": "",
    "created_at": "2024-01-20T..."
  }
}
```

### Opzione B: Test con il C# Client

```bash
cd C:\Users\admin\Downloads\apikey-auth-demo\TestClient
dotnet run
```

Inserisci: `ContentalX-TEST-001`

✅ Output: `Chiave valida!`

---

## 🎨 Step 5: Test nel Cheat (Opzionale)

### Modifica Temporanea per Test Locale

In `main.cpp`, cambia l'URL:
```cpp
// Per test locale
CustomAuth customAuth("http://localhost:3000");
```

Compila, avvia, inserisci key: `ContentalX-TEST-001`

⚠️ **IMPORTANTE**: Prima di distribuire, cambia a:
```cpp
// Per produzione
CustomAuth customAuth("https://TUO-URL.onrender.com");
```

---

## 🌐 Step 6: Deploy su Render (10 minuti)

### A. Crea Repository GitHub

```bash
cd C:\Users\admin\Downloads\apikey-auth-demo

git init
git add .
git commit -m "LINUX Auth System"
git branch -M main
git remote add origin https://github.com/TUO_USERNAME/linux-auth.git
git push -u origin main
```

### B. Deploy su Render

1. Vai su https://render.com
2. Crea account (usa GitHub)
3. Click **New +** → **Web Service**
4. Connetti repository `linux-auth`
5. Settings:
   - **Name**: `linux-auth-api`
   - **Environment**: `Node`
   - **Build Command**: `npm install`
   - **Start Command**: `npm start`
   - **Plan**: `Free`
6. **Advanced** → Add Disk:
   - **Name**: `data`
   - **Mount Path**: `/opt/render/project/src`
   - **Size**: `1 GB`
7. Click **Create Web Service**

⏳ Attendi 5-10 minuti per il deploy

✅ Ottieni URL: `https://linux-auth-api.onrender.com`

---

## 🧪 Step 7: Testa il Server Online

```powershell
# Test con il tuo nuovo URL
$headers = @{
    "x-api-key" = "ContentalX-TEST-001"
    "x-hwid" = "HWID-ONLINE-TEST"
}

Invoke-RestMethod -Uri "https://linux-auth-api.onrender.com/api/validate-key" -Method POST -Headers $headers
```

✅ Dovrebbe funzionare esattamente come in locale!

---

## 📊 Pannello Admin Online

Login: `https://linux-auth-api.onrender.com/login.html`

- Username: `admin`
- Password: `admin`

⚠️ **CAMBIA SUBITO LA PASSWORD!**

---

## 🔄 Modifica Password Admin

### Metodo 1: Via Database (Consigliato)

1. Ferma il server locale: `Ctrl+C`
2. Elimina file: `data.sqlite`
3. Modifica `db.js` (circa riga 88):

```javascript
function ensureAdminUser() {
  getUserByUsername('admin').then(user => {
    if (!user) {
      bcrypt.hash('TUA_PASSWORD_SICURA_123', 10).then(hash => {
        db.run('INSERT INTO users (username, password_hash) VALUES (?, ?)', ['admin', hash], (err) => {
          if (!err) console.log('Created admin user with new password.');
        });
      });
    }
  }).catch(console.error);
}
```

4. Riavvia: `npm start`
5. Nuovo login: `admin / TUA_PASSWORD_SICURA_123`

### Metodo 2: Aggiungi Nuovo Admin

Nel server in esecuzione, crea nuovo endpoint in `index.js`:

```javascript
// SOLO PER DEBUG - RIMUOVI DOPO!
app.post('/debug/create-admin', async (req, res) => {
  const { username, password } = req.body;
  try {
    const id = await db.createUser(username, password);
    res.json({ ok: true, id });
  } catch (err) {
    res.json({ error: err.message });
  }
});
```

Chiama con:
```powershell
$body = @{
    username = "admin2"
    password = "MIA_PASSWORD_SICURA"
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:3000/debug/create-admin" -Method POST -Body $body -ContentType "application/json"
```

---

## 📈 Features del Pannello Admin

### Genera Keys:
- **Expiry Days**: Durata key (es: 30 = 1 mese, 365 = 1 anno)
- **Max Uses**: Usi massimi (1 = singolo uso, 999999 = illimitato)
- **Count**: Quante keys generare in batch
- **Custom Part**: Identificatore custom (es: nome cliente)

### Gestisci Keys:
- **Ban**: Disattiva immediatamente (bannato = login fallito)
- **Reset Uses**: Resetta contatore usi (se max_uses limitato)
- **Delete**: Elimina permanentemente
- **View Info**: Vedi HWID, IP, created_at, used_count

---

## 🎯 Workflow Completo

### Per Vendere Keys:

1. **Cliente Acquista** → Ricevi pagamento
2. **Generi Key** → `ContentalX-CLIENTE-NOME-001`
3. **Invii Key** → Via email/Discord/Telegram
4. **Cliente Inserisce** → Nel cheat alla schermata login
5. **Sistema Valida** → Key + HWID
6. **HWID Locked** → Key funziona solo su quel PC
7. **Monitori** → Vedi chi usa cosa nel pannello admin

### Per Bannare:
1. Login admin panel
2. Trova la key
3. Click **Ban**
4. ✅ Il cliente non può più loggarsi

### Per Trial:
1. Genera key con **Expiry Days = 1** (24h)
2. Dai al cliente
3. Dopo 24h → Key scaduta automaticamente

---

## 🐛 Troubleshooting

### ❌ "npm install" fallisce
**Soluzione**:
```bash
rm -r node_modules
rm package-lock.json
npm install
```

### ❌ "Port 3000 already in use"
**Soluzione**: Cambia porta in `index.js`:
```javascript
const PORT = process.env.PORT || 3001;
```

### ❌ Key sempre invalida
**Controlla**:
1. Key generata correttamente nel DB? (vedi `data.sqlite`)
2. HWID corretto?
3. Key bannata?
4. Key scaduta?
5. Max uses raggiunto?

### ❌ Server Render dorme
**È normale** sul piano free. Soluzioni:
1. Usa https://uptimerobot.com per ping ogni 5 min
2. Passa a piano Render a pagamento ($7/mese)
3. Accetta il delay di 1 min al risveglio

---

## 🎉 COMPLETO!

Ora hai:
- ✅ Server auth funzionante
- ✅ Admin panel operativo  
- ✅ Sistema key generation
- ✅ HWID lock attivo
- ✅ Deploy online (Render)
- ✅ Client C++ pronto (CustomAuth.h)

**Next**: Integra nel cheat seguendo `INTEGRARE_NEL_CHEAT.md`

---

## 📞 Supporto

### Database Schema:

**users**:
- id, username, password_hash

**api_keys**:
- id, user_id, key, label, created_at
- expiry_days, max_uses, used_count
- banned, hwid, ip, format

### API Endpoints:

| Endpoint | Method | Descrizione |
|----------|--------|-------------|
| `/login` | POST | Admin login |
| `/api/keys` | GET | Lista keys utente |
| `/api/keys` | POST | Genera nuove keys |
| `/api/validate-key` | POST | **Valida key (usa nel cheat)** |
| `/api/keys/:id` | DELETE | Elimina key |
| `/api/keys/:id/ban` | PATCH | Ban/unban key |
| `/api/keys/:id/reset` | PATCH | Reset used_count |

### Headers per `/api/validate-key`:
```
x-api-key: ContentalX-XXX
x-hwid: HWID-VALUE
```

### Response SUCCESS:
```json
{
  "ok": true,
  "user": {...},
  "key": {...}
}
```

### Response ERROR:
```json
{
  "error": "Invalid key or HWID"
}
```
