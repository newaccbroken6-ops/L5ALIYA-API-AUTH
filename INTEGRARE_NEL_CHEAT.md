# 🔧 Come Integrare CustomAuth nel Cheat LINUX

## 📁 File Creato

Ho già creato il file `CustomAuth.h` in:
```
c:\Users\admin\Desktop\LINUX\LINUX V2\clean\examples\example_win32_directx11\Auth\CustomAuth.h
```

## 🔄 Modifiche da Fare in `main.cpp`

### 1. Sostituisci l'Include di AuthlyX

**TROVA** (circa linea 41):
```cpp
#include "Auth/AuthlyX.h"
```

**SOSTITUISCI CON**:
```cpp
#include "Auth/CustomAuth.h"
```

---

### 2. Sostituisci la Dichiarazione di AuthlyX

**TROVA** (circa linea 782):
```cpp
AuthlyX AuthlyXApp(
    "78727be22583",
    "LINUX",
    "1.0.0",
    "FBzdAzABNhJIKLwZmnuXDkd0hNZWVuQSf6vfRK9C"
);
```

**SOSTITUISCI CON**:
```cpp
// === CUSTOM AUTH SYSTEM ===
// IMPORTANTE: Sostituisci con il TUO URL di Render dopo il deploy!
CustomAuth customAuth("https://linux-auth-api.onrender.com");

// Variabile per memorizzare la API Key
char API_Key_Input[128] = "";
```

---

### 3. Modifica la Funzione di Login

**TROVA** la funzione `LoginByREALITY()` (circa linea 1208):
```cpp
void LoginByREALITY()
{
	std::string user = Authly_USER_user_char ? Authly_USER_user_char : "";
	std::string pass = Authly_USER_pass_char ? Authly_USER_pass_char : "";

	if (AuthlyXApp.Login(user, pass))
	{
		authed = true;
		Login_Verified = true;
		p_notif.AddMessage("Welcome To LINUX Panel", ICON_NOTIFICATION_FILL, c::anim::active);
		sndPlaySound("C:\\Windows\\qrxhxd.wav", SND_ASYNC | SND_FILENAME);
	}
	else
	{
		p_notif.AddMessage("Login failed", ICON_NOTIFICATION_FILL, c::anim::active);
		sndPlaySound("C:\\Windows\\3voyef.wav", SND_ASYNC | SND_FILENAME);
	}
}
```

**SOSTITUISCI CON**:
```cpp
void LoginWithCustomAuth()
{
	std::string key = API_Key_Input;

	// Controlla se la key è vuota
	if (key.empty()) {
		p_notif.AddMessage("Please enter API Key", ICON_NOTIFICATION_FILL, c::anim::active);
		sndPlaySound("C:\\Windows\\3voyef.wav", SND_ASYNC | SND_FILENAME);
		return;
	}

	// Valida la key con il server
	if (customAuth.ValidateKey(key))
	{
		authed = true;
		Login_Verified = true;
		p_notif.AddMessage("Welcome To LINUX Panel", ICON_NOTIFICATION_FILL, c::anim::active);
		sndPlaySound("C:\\Windows\\qrxhxd.wav", SND_ASYNC | SND_FILENAME);
	}
	else
	{
		p_notif.AddMessage("Invalid API Key or HWID", ICON_NOTIFICATION_FILL, c::anim::active);
		sndPlaySound("C:\\Windows\\3voyef.wav", SND_ASYNC | SND_FILENAME);
	}
}
```

---

### 4. Rimuovi l'Init di AuthlyX

**TROVA** (circa linea 1928):
```cpp
static bool FirstStart = true;
if (FirstStart == true) {
	if (!AuthlyXApp.Init()) {
		// Failed to initialize - terminate
		MessageBoxA(nullptr, "Failed to initialize authentication system", "LINUX", MB_OK | MB_ICONERROR);
		return 0;
	}

	FirstStart = false;
}
```

**SOSTITUISCI CON**:
```cpp
// CustomAuth non richiede init - è pronto all'uso
static bool FirstStart = true;
if (FirstStart == true) {
	FirstStart = false;
}
```

---

### 5. Modifica il Login Screen UI

**TROVA** la sezione degli input nel login (circa linea 9345-9365):
```cpp
// Input fields
ImGui::SetCursorPos(ImVec2(60, 130));
ImGui::BeginChild(("Inputs"), ImVec2(255, 150), 0);

// Username Input - FIXED: Using ImGui::InputText instead of InputTextEx
ImGui::PushItemWidth(c::size2.x - 80);
ImGui::InputText("##username_input", Authly_USER_user_char, 64);
ImGui::PopItemWidth();
ImGui::SetCursorPosY(ImGui::GetCursorPosY() + 5);

// Password Input - FIXED: Using ImGui::InputText with password flag
ImGui::PushItemWidth(c::size2.x - 80);
ImGui::InputText("##password_input", Authly_USER_pass_char, 64, ImGuiInputTextFlags_Password);
ImGui::PopItemWidth();
ImGui::SetCursorPosY(ImGui::GetCursorPosY() + 5);

// Sign In button - COLLEGATO AD AUTHLY
if (custom::Button(ICON_USER_1_LINE "Sign In", ImVec2(255, 40))) {
	// Chiama la funzione di login vera
	LoginByREALITY();
}
```

**SOSTITUISCI CON**:
```cpp
// Input fields
ImGui::SetCursorPos(ImVec2(60, 140));
ImGui::BeginChild(("Inputs"), ImVec2(255, 180), 0);

// API Key Input
ImGui::PushItemWidth(c::size2.x - 80);
ImGui::Text("Enter your API Key:");
ImGui::SetCursorPosY(ImGui::GetCursorPosY() + 5);
ImGui::InputText("##api_key_input", API_Key_Input, 128, ImGuiInputTextFlags_CharsUppercase);
ImGui::PopItemWidth();
ImGui::SetCursorPosY(ImGui::GetCursorPosY() + 10);

// Mostra HWID (utile per supporto clienti)
PushFont(font::LexendDecaSmall);
ImGui::TextColored(ImVec4(0.6f, 0.6f, 0.6f, 0.8f), "HWID: %s", customAuth.GetHWID().c_str());
PopFont();
ImGui::SetCursorPosY(ImGui::GetCursorPosY() + 10);

// Activate button
if (custom::Button(ICON_USER_1_LINE " Activate", ImVec2(255, 40))) {
	LoginWithCustomAuth();
}
```

---

## 📝 Riassunto Modifiche

### File Modificati:
1. **main.cpp**:
   - Sostituito include AuthlyX con CustomAuth
   - Sostituito oggetto AuthlyXApp con customAuth
   - Modificata funzione login
   - Rimosso AuthlyX.Init()
   - Modificato UI login (da username/password a API Key)

### File Aggiunti:
1. **Auth/CustomAuth.h**: Sistema di autenticazione custom

### Variabili Sostituite:
- ❌ `Authly_USER_user_char` → ✅ `API_Key_Input`
- ❌ `Authly_USER_pass_char` → ✅ (rimosso)
- ❌ `AuthlyXApp.Login()` → ✅ `customAuth.ValidateKey()`
- ❌ `AuthlyXApp.Init()` → ✅ (non necessario)

---

## 🎯 Come Funziona il Nuovo Sistema

### Per il Cliente:
1. Tu generi una API key dal pannello admin: `ContentalX-CLIENTE-001`
2. Il cliente inserisce la key nel cheat
3. Il cheat invia key + HWID al tuo server
4. Server valida e lega la key all'HWID del cliente
5. Se valida → Cheat si attiva
6. La key funziona SOLO su quel PC (HWID locked)

### Per Te (Admin):
1. Login su: `https://TUO-URL.onrender.com/admin.html`
2. Puoi:
   - Generare nuove keys
   - Bannare keys (stop immediato)
   - Vedere chi usa quale key (HWID + IP)
   - Resettare usi
   - Eliminare keys

---

## 🔒 Sicurezza e Vantaggi

### ✅ Vantaggi rispetto ad AuthlyX:
- **Tuo Server**: Controllo totale
- **Gratis**: Nessun abbonamento
- **Privato**: Solo tu hai accesso
- **Personalizzabile**: Puoi modificare tutto
- **HWID Lock**: Ogni key = 1 PC
- **Ban Istantaneo**: Disattivi una key in tempo reale

### 🔐 Sicurezza:
- Comunicazione HTTPS (crittografata)
- HWID binding (anti-share)
- Session management
- Bcrypt password hashing
- Rate limiting (se lo aggiungi)

---

## 🧪 Test del Sistema

### Prima di hostare:
```bash
cd C:\Users\admin\Downloads\apikey-auth-demo
npm install
npm start
```

Server locale: `http://localhost:3000`

### Dopo il deploy su Render:
1. Copia l'URL del tuo server (es: `https://linux-auth-api.onrender.com`)
2. Sostituisci in `main.cpp`:
```cpp
CustomAuth customAuth("https://linux-auth-api.onrender.com");
```
3. Compila il cheat
4. Genera una key test dal pannello admin
5. Inserisci la key nel cheat
6. ✅ Dovrebbe autenticare!

---

## ❓ FAQ

### Q: Il server è sempre attivo?
**A**: Su Render free, dorme dopo 15 min di inattività. Si risveglia in ~1 min al primo login.

### Q: Posso cambiare il formato delle keys?
**A**: Sì! Modifica `db.js` riga 88:
```javascript
const token = format + suffix;  // format = "LINUX-" invece di "ContentalX-"
```

### Q: Come limito gli usi di una key?
**A**: Quando generi una key, setta "Max Uses" (es: 1 = usa una volta sola, 999999 = illimitato)

### Q: Come faccio trial keys?
**A**: Genera key con "Expiry Days" = 1 (scade dopo 1 giorno)

### Q: Posso vedere chi usa le keys?
**A**: Sì! Nel pannello admin vedi HWID + IP di ogni key attiva

---

## 🚀 Prossimi Passi

1. ✅ Leggi `GUIDA_COMPLETA_HOSTING.md`
2. ✅ Fai il deploy su Render
3. ✅ Applica le modifiche qui sopra a `main.cpp`
4. ✅ Compila e testa
5. ✅ Genera keys per i clienti
6. 🎉 Profit!
