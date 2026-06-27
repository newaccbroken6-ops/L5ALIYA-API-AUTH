# 🚀 Server Auth ATTIVO - Quick Guide

## ✅ STATUS: SERVER RUNNING

```
🌐 URL: http://localhost:3000
📊 Status: ONLINE
🔑 Formato Keys: SUPERNOVA-XXXXXX
👤 Admin: admin / admin
```

---

## 🎯 3 Passi Veloci

### 1️⃣ Apri Admin Panel
```
http://localhost:3000/login.html
```
Login: `admin` / `admin`

### 2️⃣ Genera Key
```
http://localhost:3000/admin.html
```
- Expiry: `30`
- Max Uses: `999999`
- Custom: `TEST-001`
- Generate!

Risultato: `SUPERNOVA-TEST-001`

### 3️⃣ Testa nel Cheat
1. Compila il cheat
2. Avvia e inserisci key: `SUPERNOVA-TEST-001`
3. Click "Activate"
4. ✅ Done!

---

## 🧪 Test API (PowerShell)

```powershell
$headers = @{
    "x-api-key" = "SUPERNOVA-TEST-001"
    "x-hwid" = "TEST-HWID"
}
Invoke-RestMethod -Uri "http://localhost:3000/api/validate-key" -Method POST -Headers $headers
```

---

## 🛑 Stop Server

Premi `Ctrl+C` nel terminale dove gira il server

---

## 📚 Guide Complete

| File | Descrizione |
|------|-------------|
| `SERVER_ATTIVO.txt` | Istruzioni dettagliate |
| `GUIDA_COMPLETA_HOSTING.md` | Deploy su Render |
| `TEST_API.ps1` | Script test automatico |

---

## 🎉 Pronto per i Test!
