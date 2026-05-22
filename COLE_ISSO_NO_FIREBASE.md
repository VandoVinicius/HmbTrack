# Firebase funcionando — faça isso AGORA (5 min)

Projeto: **hmb-transportes**

## 1. Authentication (login)

1. [Firebase Console](https://console.firebase.google.com) → **hmb-transportes**
2. **Authentication** → **Sign-in method**
3. **E-mail/senha** → **Ativar** → Salvar

## 2. Firestore (banco) — OBRIGATÓRIO

1. **Firestore Database** → se não existir, **Criar banco** (modo produção)
2. Aba **Regras** (Rules)
3. **Apague tudo** e cole isto (regras de teste — usuário logado pode ler/escrever):

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

4. Clique **Publicar** (Publish)

Sem publicar regras, o app dá erro **Missing or insufficient permissions**.

## 3. Testar no PC

Dê duplo clique em:

`C:\Users\Joaov\hmb-track\hmbtrack\TESTAR.bat`

Ou no PowerShell:

```powershell
cd C:\Users\Joaov\hmb-track\hmbtrack
npx --yes serve -l 5500
```

Abra **http://localhost:5500**

1. **Sou Administrador** → **Criar Conta**
2. **Nova Entrega** → criar uma entrega

## 4. App Android

O Android usa `google-services.json` (pacote `com.hmbtransportes.hmbtrack`).
O site usa `web\firebase-config.js`.
Os dois usam o **mesmo** login e banco se apontarem para **hmb-transportes**.

## Arquivos Firebase no seu PC

| Arquivo | Uso |
|---------|-----|
| `hmbtrack\firebase-config.js` | Credenciais Web (já preenchido) |
| `hmbtrack\firebase-init.js` | Liga Auth + Firestore no app |
| `hmbtrack\index.html` | App HMB Track (arquivo principal) |
| `firestore.rules` | Regras seguras (deploy com Firebase CLI depois) |
