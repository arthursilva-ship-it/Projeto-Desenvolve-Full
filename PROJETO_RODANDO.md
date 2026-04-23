# ✅ PROJETO SUBIDO COM SUCESSO!

## 🎉 Status dos Serviços

| Serviço | Status | URL |
|---------|--------|-----|
| **Frontend (Angular)** | ✅ RODANDO | [http://localhost:4310](http://localhost:4310) |
| **Backend (FastAPI)** | ✅ RODANDO | [http://127.0.0.1:8110](http://127.0.0.1:8110) |
| **MongoDB** | ✅ RODANDO | mongodb://127.0.0.1:27017 |

---

## 🌐 Acesse a Aplicação

### 1. Abra o navegador e vá para:
```
http://localhost:4310
```

### 2. Crie uma conta (se for primeira vez):
- Clique em "Não tem conta? Criar conta"
- Preencha os dados:
  - **Nome**: Digite seu nome
  - **Email**: Digite um email válido
  - **Senha**: Mínimo 6 caracteres
  - **Confirmar senha**: Confirme a mesma senha

### 3. Faça Login:
- Use o email e senha que cadastrou

### 4. Crie e Gerencie Tarefas:
- Digite o título da tarefa
- Clique em "Adicionar"
- Altere o status: Pendente → Em andamento → Concluída
- Delete tarefas clicando no ícone de lixeira

---

## 📚 Recursos Úteis

### Documentação da API (Swagger):
```
http://127.0.0.1:8110/docs
```

Aqui você pode testar todos os endpoints manualmente!

### Documentação OpenAPI:
```
http://127.0.0.1:8110/openapi.json
```

---

## 🛠️ Terminais Necessários

Deixe os seguintes terminais abertos:

### Terminal 1: Backend (FastAPI)
```powershell
cd "c:\Users\PDITA122\Downloads\projeto (1)\projeto\backend"
.\venv\Scripts\activate
uvicorn main:app --host 127.0.0.1 --port 8110 --reload
```

### Terminal 2: Frontend (Angular)
```powershell
cd "c:\Users\PDITA122\Downloads\projeto (1)\projeto\frontend"
npm start -- --port 4310
```

### Terminal 3: MongoDB (se necessário)
Se MongoDB não estiver rodando, abra outro terminal:
```powershell
mongod
```

---

## 🔍 Verificar Erros

### Se o Frontend não consegue chamar a API:

Verifique o console do navegador (F12 → Console) para ver os erros.

Mais comum: O backend pode estar desligado.

**Solução**: Verifique se o backend está rodando na porta 8110

### Se receber erro "Email já cadastrado":

Use outro email para criar uma nova conta!

---

## 📊 Arquitetura

```
┌─────────────────────────────────────────────────┐
│           NAVEGADOR (Cliente)                   │
│       http://localhost:4310                     │
│                                                 │
│  ┌─────────────────────────────────────────┐   │
│  │  Angular 19 (Frontend)                  │   │
│  │  - Login Component                      │   │
│  │  - Register Component                   │   │
│  │  - Tasks Component                      │   │
│  │  - API Service (chamadas HTTP)          │   │
│  └─────────────────────────────────────────┘   │
└──────────────────┬──────────────────────────────┘
                   │
         HTTP (CORS habilitado)
                   │
┌──────────────────▼──────────────────────────────┐
│      FastAPI Backend                            │
│      http://127.0.0.1:8110                      │
│                                                 │
│  ┌─────────────────────────────────────────┐   │
│  │  Routes (auth + tasks)                  │   │
│  │  - POST /register                       │   │
│  │  - POST /login                          │   │
│  │  - POST /tasks                          │   │
│  │  - GET /tasks                           │   │
│  │  - PATCH /tasks/{title}/status          │   │
│  │  - DELETE /tasks/{title}                │   │
│  │                                         │   │
│  │  Auth (JWT)                             │   │
│  │  - Hash de senhas (bcrypt)              │   │
│  │  - Geração de tokens                    │   │
│  │                                         │   │
│  │  Models (Pydantic)                      │   │
│  │  - UserRegister, UserLogin              │   │
│  │  - Task, TaskStatusUpdate               │   │
│  └─────────────────────────────────────────┘   │
└──────────────────┬──────────────────────────────┘
                   │
           PyMongo (driver)
                   │
┌──────────────────▼──────────────────────────────┐
│        MongoDB (Banco de Dados)                 │
│      mongodb://127.0.0.1:27017                  │
│                                                 │
│  Database: taskflow                             │
│  - Collection: users                            │
│  - Collection: tasks                            │
└─────────────────────────────────────────────────┘
```

---

## 💡 Dicas Úteis

### Hot Reload:

- **Frontend**: Salve um arquivo TypeScript/HTML e verá a mudança automaticamente
- **Backend**: Salve um arquivo Python e o uvicorn reiniciará automaticamente

### Teste um Endpoint:

1. Vá para http://127.0.0.1:8110/docs
2. Expanda um endpoint (ex: POST /register)
3. Clique em "Try it out"
4. Preencha os dados
5. Clique em "Execute"

---

## ⚠️ Problemas Comuns

### Porta 8110 ou 4310 já em uso:

**Solução**: Mude as portas:
```powershell
# Backend em outra porta
uvicorn main:app --host 127.0.0.1 --port 8111

# Frontend em outra porta
npm start -- --port 4311
```

### MongoDB não encontrado:

**Solução 1**: Instale:
```powershell
# Via Chocolatey
choco install mongodb

# Ou baixe manualmente
https://www.mongodb.com/try/download/community
```

**Solução 2**: Use Docker:
```powershell
docker run -d -p 27017:27017 --name mongodb mongo:latest
```

---

## 🎓 Próximos Passos

- Explore a API em http://127.0.0.1:8110/docs
- Teste todos os endpoints
- Modifique o código do frontend/backend
- As mudanças recarregarão automaticamente (hot reload)

---

## 📞 Suporte

Se encontrar problemas:

1. Verifique se todos os 3 serviços estão rodando (Frontend, Backend, MongoDB)
2. Limpe o cache do navegador (Ctrl+Shift+Del)
3. Verifique os logs nos terminais
4. Procure mensagens de erro detalhadas

---

**Bom desenvolvimento! 🚀**

Criado em: 23 de abril de 2026
