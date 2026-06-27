# 🚀 GUIDA COMPLETA: Hostare il tuo Sistema di Autenticazione

## 📋 Indice
1. [Cosa Hai](#cosa-hai)
2. [Opzioni di Hosting](#opzioni-di-hosting)
3. [Hosting su Render (CONSIGLIATO - GRATIS)](#hosting-su-render)
4. [Hosting su Vercel](#hosting-su-vercel)
5. [Test del Server](#test-del-server)
6. [Integrare nel Cheat C++](#integrare-nel-cheat-c)

---

## 🎯 Cosa Hai

Il tuo progetto `apikey-auth-demo` è un sistema di autenticazione completo:

### Backend (Node.js + SQLite):
- **Login Admin**: Username/password per gestire le chiavi
- **Generazione API Keys**: Crei chiavi con scadenza e limite usi
- **Validazione Keys**: Endpoint per verificare le chiavi dal cheat
- **HWID Lock**: Ogni chiave si lega al primo PC che la usa

### Database (SQLite):
- Memorizza utenti, chiavi API, HWID, IP, scadenze

### Admin UI:
- Interfaccia web per gestire le chiavi: `admin.html`

---

## 🌐 Opzioni di Hosting

### 1. **Render.com** (✅ CONSIGLIATO)
- ✅ **100% GRATIS** (piano free)
- ✅ Supporta SQLite con persistent disk
- ✅ Auto-deploy da GitHub
- ✅ HTTPS automatico
- ⚠️ Il server "dorme" dopo 15 min di inattività (si risveglia in ~1 min)

### 2. **Railway.app**
- ✅ Gratis per $5 credito/mese
- ✅ Più veloce di Render
- ⚠️ Richiede carta di credito (no addebiti se resti sotto $5)

### 3. **Vercel**
- ⚠️ Richiede modifiche al codice (serverless functions)
- ❌ Non supporta SQLite nativamente (serve PostgreSQL/MySQL)

---

## 🎨 HOSTING SU RENDER (GRATIS E FACILE)

### Step 1: Prepara il Progetto per Render

1. **Crea un file `.gitignore`** (se non esiste):
```
node_modules/
data.sqlite
.env
```

2. **Crea file `render.yaml`** nella root del progetto:
```yaml
services:
  - type: web
    name: linux-auth-api
    env: node
    buildCommand: npm install
    startCommand: npm start
    disk:
      name: data
      mountPath: /opt/render/project/src
      sizeGB: 1
    envVars:
      - key: PORT
        value: 10000
```

3. **Modifica `package.json`** per specificare la versione di Node:
```json
{
  "name": "apikey-auth-demo",
  "version": "1.0.0",
  "main": "index.js",
  "engines": {
    "node": ">=18.x"
  },
  "scripts": {
    "start": "node index.js"
  },
  "dependencies": {
    "express": "^4.18.2",
    "sqlite3": "^5.1.6",
    "bcrypt": "^5.1.0",
    "uuid": "^9.0.0",
    "body-parser": "^1.20.2",
    "express-session": "^1.17.3",
    "cors": "^2.8.5"
  }
}
```

### Step 2: Crea Repository GitHub

1. Vai su https://github.com e crea nuovo repository (es: `linux-auth-api`)
2. Nel tuo terminale, nella cartella `apikey-auth-demo`:

```bash
cd C:\Users\admin\Downloads\apikey-auth-demo

git init
git add .
git commit -m "Initial commit - LINUX Auth System"
git branch -M main
git remote add origin https://github.com/TUO_USERNAME/linux-auth-api.git
git push -u origin main
```

### Step 3: Deploy su Render

1. Vai su https://render.com e crea un account (usa GitHub)
2. Click su **"New +"** → **"Web Service"**
3. Connetti il tuo repository `linux-auth-api`
4. Configura:
   - **Name**: `linux-auth-api`
   - **Environment**: `Node`
   - **Build Command**: `npm install`
   - **Start Command**: `npm start`
   - **Plan**: `Free`
5. Click **"Advanced"** e aggiungi:
   - **Disk Name**: `data`
   - **Mount Path**: `/opt/render/project/src`
   - **Size**: `1 GB`
6. Click **"Create Web Service"**

⏳ Render ora farà il deploy (5-10 minuti)

### Step 4: Ottieni il tuo URL

Dopo il deploy, avrai un URL tipo:
```
https://linux-auth-api.onrender.com
```

✅ Il tuo server è LIVE!

---

## 🧪 Test del Server

### 1. Test Admin Login

Apri nel browser:
```
https://linux-auth-api.onrender.com/login.html
```

Login:
- **Username**: `admin`
- **Password**: `admin`

⚠️ **IMPORTANTE**: Cambia la password dopo il primo login!

### 2. Crea una API Key

1. Dopo il login vai su: `https://linux-auth-api.onrender.com/admin.html`
2. Setta:
   - **Expiry Days**: 30 (durata key)
   - **Max Uses**: 999999 (usi illimitati)
   - **Count**: 1 (quante keys generare)
   - **Custom Part**: LINUX-001 (identificatore custom)
3. Click **"Generate Keys"**
4. Copia la key generata (es: `ContentalX-LINUX-001`)

### 3. Test Validazione Key con cURL

```bash
curl -X POST https://linux-auth-api.onrender.com/api/validate-key \
  -H "x-api-key: ContentalX-LINUX-001" \
  -H "x-hwid: TEST-HWID-12345" \
  -H "Content-Type: application/json"
```

Risposta SUCCESS:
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

---

## 🔧 INTEGRARE NEL CHEAT C++

### Creare `CustomAuth.h`

Crea questo file nella cartella `Auth`:

```cpp
#pragma once
#include <windows.h>
#include <winhttp.h>
#include <string>
#include <sstream>
#pragma comment(lib, "winhttp.lib")

class CustomAuth {
private:
    std::string apiUrl;
    std::string apiKey;
    std::string hwid;

    // Genera HWID univoco del PC
    std::string GenerateHWID() {
        DWORD volumeSerialNumber = 0;
        GetVolumeInformationA("C:\\", NULL, 0, &volumeSerialNumber, NULL, NULL, NULL, 0);
        
        std::stringstream ss;
        ss << "HWID-" << std::hex << volumeSerialNumber;
        return ss.str();
    }

    // Fa una richiesta HTTP POST
    std::string HttpPost(const std::string& path, const std::string& apiKeyHeader, const std::string& hwidHeader) {
        // Parse URL
        std::wstring wUrl(apiUrl.begin(), apiUrl.end());
        URL_COMPONENTS urlComp = { 0 };
        urlComp.dwStructSize = sizeof(urlComp);
        WCHAR hostName[256] = { 0 };
        WCHAR urlPath[1024] = { 0 };
        urlComp.lpszHostName = hostName;
        urlComp.dwHostNameLength = 256;
        urlComp.lpszUrlPath = urlPath;
        urlComp.dwUrlPathLength = 1024;

        if (!WinHttpCrackUrl(wUrl.c_str(), (DWORD)wUrl.length(), 0, &urlComp)) {
            return "";
        }

        HINTERNET hSession = WinHttpOpen(L"CustomAuth/1.0", 
            WINHTTP_ACCESS_TYPE_DEFAULT_PROXY, 
            WINHTTP_NO_PROXY_NAME, 
            WINHTTP_NO_PROXY_BYPASS, 0);

        if (!hSession) return "";

        HINTERNET hConnect = WinHttpConnect(hSession, hostName, urlComp.nPort, 0);
        if (!hConnect) {
            WinHttpCloseHandle(hSession);
            return "";
        }

        std::wstring wPath(path.begin(), path.end());
        DWORD flags = (urlComp.nScheme == INTERNET_SCHEME_HTTPS) ? WINHTTP_FLAG_SECURE : 0;

        HINTERNET hRequest = WinHttpOpenRequest(hConnect, L"POST", wPath.c_str(), 
            NULL, WINHTTP_NO_REFERER, WINHTTP_DEFAULT_ACCEPT_TYPES, flags);

        if (!hRequest) {
            WinHttpCloseHandle(hConnect);
            WinHttpCloseHandle(hSession);
            return "";
        }

        // Headers
        std::wstring apiKeyHdr = L"x-api-key: " + std::wstring(apiKeyHeader.begin(), apiKeyHeader.end());
        std::wstring hwidHdr = L"x-hwid: " + std::wstring(hwidHeader.begin(), hwidHeader.end());
        std::wstring headers = apiKeyHdr + L"\r\n" + hwidHdr + L"\r\nContent-Type: application/json\r\n";

        BOOL bResults = WinHttpSendRequest(hRequest, headers.c_str(), -1, 
            WINHTTP_NO_REQUEST_DATA, 0, 0, 0);

        if (!bResults) {
            WinHttpCloseHandle(hRequest);
            WinHttpCloseHandle(hConnect);
            WinHttpCloseHandle(hSession);
            return "";
        }

        bResults = WinHttpReceiveResponse(hRequest, NULL);
        if (!bResults) {
            WinHttpCloseHandle(hRequest);
            WinHttpCloseHandle(hConnect);
            WinHttpCloseHandle(hSession);
            return "";
        }

        std::string response;
        DWORD dwSize = 0;
        DWORD dwDownloaded = 0;

        do {
            dwSize = 0;
            if (!WinHttpQueryDataAvailable(hRequest, &dwSize)) break;
            if (dwSize == 0) break;

            char* buffer = new char[dwSize + 1];
            ZeroMemory(buffer, dwSize + 1);

            if (WinHttpReadData(hRequest, buffer, dwSize, &dwDownloaded)) {
                response.append(buffer, dwDownloaded);
            }
            delete[] buffer;
        } while (dwSize > 0);

        WinHttpCloseHandle(hRequest);
        WinHttpCloseHandle(hConnect);
        WinHttpCloseHandle(hSession);

        return response;
    }

public:
    CustomAuth(const std::string& url) : apiUrl(url) {
        hwid = GenerateHWID();
    }

    bool ValidateKey(const std::string& key) {
        apiKey = key;
        std::string response = HttpPost("/api/validate-key", key, hwid);

        // Check se la risposta contiene "ok":true
        if (response.find("\"ok\":true") != std::string::npos || 
            response.find("\"ok\": true") != std::string::npos) {
            return true;
        }

        return false;
    }

    std::string GetHWID() {
        return hwid;
    }
};
```

### Modificare `main.cpp` per usare CustomAuth

Sostituisci la parte di AuthlyX con questo:

```cpp
// === CUSTOM AUTH SYSTEM ===
#include "Auth/CustomAuth.h"

// Configura il tuo URL di Render
CustomAuth auth("https://linux-auth-api.onrender.com");

// Variabili per login
char API_Key_Input[128] = "";
bool authed = false;
bool Login_Verified = false;

void LoginWithCustomAuth() {
    std::string key = API_Key_Input;
    
    if (key.empty()) {
        p_notif.AddMessage("Please enter API key", ICON_NOTIFICATION_FILL, c::anim::active);
        return;
    }

    if (auth.ValidateKey(key)) {
        authed = true;
        Login_Verified = true;
        p_notif.AddMessage("Welcome to LINUX Panel!", ICON_NOTIFICATION_FILL, c::anim::active);
        sndPlaySound("C:\\Windows\\qrxhxd.wav", SND_ASYNC | SND_FILENAME);
    } else {
        p_notif.AddMessage("Invalid API Key", ICON_NOTIFICATION_FILL, c::anim::active);
        sndPlaySound("C:\\Windows\\3voyef.wav", SND_ASYNC | SND_FILENAME);
    }
}
```

### Modificare la Login UI

Nel login screen cambia l'input da username/password a solo API Key:

```cpp
// Login Screen
ImGui::SetCursorPos(ImVec2(60, 150));
ImGui::BeginChild("Inputs", ImVec2(255, 100), 0);

// API Key Input
ImGui::PushItemWidth(c::size2.x - 80);
ImGui::InputText("##api_key_input", API_Key_Input, 128);
ImGui::PopItemWidth();
ImGui::SetCursorPosY(ImGui::GetCursorPosY() + 5);

// Mostra HWID (per supporto clienti)
ImGui::TextColored(ImVec4(0.7f, 0.7f, 0.7f, 1.0f), "HWID: %s", auth.GetHWID().c_str());
ImGui::SetCursorPosY(ImGui::GetCursorPosY() + 5);

// Login Button
if (custom::Button(ICON_USER_1_LINE "Activate", ImVec2(255, 40))) {
    LoginWithCustomAuth();
}

ImGui::EndChild();
```

---

## 📊 Gestione Clienti

### Come dare le key ai clienti:

1. Vai su `https://linux-auth-api.onrender.com/admin.html`
2. Genera una key con nome custom (es: `CLIENTE-001`)
3. Dai la key al cliente: `ContentalX-CLIENTE-001`
4. Il cliente inserisce la key nel cheat
5. La key si lega automaticamente al suo HWID al primo uso

### Funzionalità Admin:

- **Ban Key**: Disattiva una key immediatamente
- **Reset Uses**: Resetta il contatore usi
- **Delete Key**: Elimina completamente
- **View HWID/IP**: Vedi chi usa la key

---

## 🔒 Sicurezza

### Cambia Password Admin:

Modifica `db.js` riga dove crea l'admin:
```javascript
bcrypt.hash('TUA_PASSWORD_SICURA', 10).then(hash => {
    db.run('INSERT INTO users (username, password_hash) VALUES (?, ?)', 
           ['admin', hash], ...);
});
```

Elimina `data.sqlite` e riavvia il server per applicare.

### Cambia Session Secret:

In `index.js`:
```javascript
app.use(session({ 
    secret: 'TUO_SECRET_RANDOM_LUNGO_123!@#', 
    resave: false, 
    saveUninitialized: false 
}));
```

---

## ❓ Troubleshooting

### Server dorme su Render?
- È normale sul piano free
- Si risveglia in ~1 minuto al primo login
- Soluzione: usa un servizio di ping (uptimerobot.com) per tenerlo sveglio

### SQLite non si aggiorna?
- Verifica che il disk sia montato correttamente su Render
- Controlla i logs su Render dashboard

### CORS errors?
- Il server ha già CORS abilitato
- Se problemi, aggiungi il tuo dominio in `index.js`

---

## 🎉 FATTO!

Ora hai:
- ✅ Server API hostato GRATIS
- ✅ Admin panel per gestire keys
- ✅ Sistema HWID lock
- ✅ Client C++ integrato nel cheat

**URL Admin**: https://linux-auth-api.onrender.com/admin.html  
**Login**: admin / admin (CAMBIA SUBITO!)
