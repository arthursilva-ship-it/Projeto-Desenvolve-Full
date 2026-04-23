# 🚀 Guia Rápido - Iniciar o Projeto

## ⚠️ IMPORTANTE: MongoDB

O projeto depende do **MongoDB** rodando localmente. Você precisa iniciar ele ANTES de subir o backend.

### Opção 1: Se você já tem MongoDB instalado

Abra um PowerShell e execute:

```powershell
mongod
```

Isto iniciará o servidor MongoDB na porta 27017 (padrão).

### Opção 2: MongoDB no Docker (recomendado)

Se você tem Docker instalado:

```powershell
docker run -d -p 27017:27017 --name mongodb mongo:latest
```

Isto criará um container MongoDB.

---

## ✅ Passo a Passo para Subir o Projeto

### 1️⃣ Inicie o MongoDB PRIMEIRO

```powershell
mongod
# ou com Docker:
docker start mongodb
```

### 2️⃣ Inicie o Backend (FastAPI)

Abra um novo PowerShell e execute:

```powershell
cd "c:\Users\PDITA122\Downloads\projeto (1)\projeto\backend"
.\venv\Scripts\activate
uvicorn main:app --host 127.0.0.1 --port 8110 --reload
```

Você verá:
```
INFO:     Uvicorn running on http://127.0.0.1:8110 (Press CTRL+C to quit)
```

### 3️⃣ Inicie o Frontend (Angular)

Abra outro PowerShell e execute:

```powershell
cd "c:\Users\PDITA122\Downloads\projeto (1)\projeto\frontend"
npm start -- --port 4310
```

Você verá:
```
➜  Local:   http://localhost:4310/
```

---

## 🌐 Acessar a Aplicação

| Serviço | URL |
|---------|-----|
| **Frontend** | http://localhost:4310 |
| **Backend API** | http://127.0.0.1:8110 |
| **Documentação API** | http://127.0.0.1:8110/docs |
| **MongoDB** | mongodb://127.0.0.1:27017 |

---

## 📝 Dados de Teste

Crie uma conta para testar:

- **Nome**: João Silva
- **Email**: joao@example.com
- **Senha**: 123456

Depois faça login e crie suas tarefas! 📋

---

## 🔧 Solução de Problemas

### Backend não inicia

❌ **Erro**: `Connection refused` ou `Cannot connect to MongoDB`

✅ **Solução**: Certifique-se que o MongoDB está rodando:
```powershell
mongod
```

### Frontend não carrega

❌ **Erro**: `ERR_CONNECTION_REFUSED` ao chamar a API

✅ **Solução**: Verifique se o backend está rodando na porta 8110

### Port já está em uso

❌ **Erro**: `Address already in use`

✅ **Solução**: Mude a porta:
- Backend: `uvicorn main:app --host 127.0.0.1 --port 8111`
- Frontend: `npm start -- --port 4311`

---

## 📚 Estrutura do Projeto

```
projeto/
├── backend/          (FastAPI + MongoDB)
│   ├── main.py       (aplicação principal)
│   ├── routes.py     (endpoints da API)
│   ├── auth.py       (autenticação com JWT)
│   ├── database.py   (conexão MongoDB)
│   ├── models.py     (modelos Pydantic)
│   └── requirements.txt
│
└── frontend/         (Angular 19)
    ├── src/
    │   ├── app/
    │   │   ├── pages/
    │   │   │   ├── login/
    │   │   │   ├── register/
    │   │   │   └── tasks/
    │   │   └── services/
    │   │       └── api.service.ts
    │   └── index.html
    └── package.json
```

---

## 🎯 Fluxo da Aplicação

1. **Cadastro/Login** → Token JWT gerado
2. **Frontend** → Salva token em localStorage
3. **Requisições** → Token enviado no header Authorization
4. **Backend** → Valida token e retorna dados do usuário
5. **MongoDB** → Armazena usuários e tarefas

---

Bom desenvolvimento! 🎉
