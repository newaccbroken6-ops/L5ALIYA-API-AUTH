# 🔐 LINUX Auth System - API Key Authentication

Sistema completo di autenticazione con API Keys per cheat/software con HWID lock.

## 🌟 Features

- ✅ **Admin Panel** - Gestisci chiavi API da interfaccia web
- ✅ **HWID Lock** - Ogni chiave si lega al primo PC che la usa
- ✅ **Scadenza & Limiti** - Configura durata e numero usi per chiave
- ✅ **Ban System** - Banna chiavi istantaneamente
- ✅ **SQLite Database** - Database locale persistente
- ✅ **CORS Enabled** - Integrabile in qualsiasi client

## 🚀 Deploy su Render

Questo progetto è configurato per deploy automatico su Render.com (hosting gratuito).

### Quick Start:

1. Forka o pusha questo repo su GitHub
2. Vai su [render.com](https://render.com)
3. Crea un nuovo "Web Service"
4. Connetti il repository
5. Render userà automaticamente `render.yaml` per la configurazione
6. Deploy automatico! 🎉

### Dopo il Deploy:

- **Admin URL**: `https://tuo-servizio.onrender.com/admin.html`
- **Login Default**: 
  - Username: `admin`
  - Password: `admin`
  - ⚠️ **CAMBIA SUBITO LA PASSWORD!**

## 📝 Endpoints API

### POST `/api/validate-key`
Valida una API key con HWID lock.

**Headers:**
```
x-api-key: TUA_API_KEY
x-hwid: HWID_DEL_CLIENT
```

**Response Success:**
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
    "created_at": "2024-01-20T10:30:00.000Z"
  }
}
```

**Response Error:**
```json
{
  "error": "Invalid key or HWID"
}
```

## 🔧 Configurazione Locale

```bash
# Installa dipendenze
npm install

# Avvia server
npm start
```

Server locale: `http://localhost:3000`

## 📚 Documentazione Completa

Vedi `GUIDA_COMPLETA_HOSTING.md` per:
- Setup dettagliato
- Integrazione con client C#/C++
- Troubleshooting
- Sicurezza

## 📄 Licenza

MIT License - Usa liberamente per i tuoi progetti!
