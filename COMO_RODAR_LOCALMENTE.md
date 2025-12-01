# 🚀 Como Rodar DevQuiz Localmente

## ⚡ Quick Start (Rápido)

### Option 1: Clique duplo (Mais Fácil)
1. Vá para a raiz do projeto
2. Procure por `RUN_LOCALLY.bat`
3. **Clique duplo** para executar
4. O script fará tudo automaticamente:
   - ✅ Criar/ativar virtualenv do Python
   - ✅ Instalar dependências (pip)
   - ✅ Aplicar migrations do banco
   - ✅ Iniciar servidor Django (backend)
   - ✅ Instalar dependências do npm
   - ✅ Compilar frontend React/Vite
   - ✅ Iniciar servidor HTTP
   - ✅ Abrir navegador automaticamente

### Option 2: PowerShell (Mais Controle)
1. Abra PowerShell na raiz do projeto
2. Execute:
```powershell
.\RUN_LOCALLY.ps1
```

---

## 📋 Requisitos

Certifique-se que você tem instalado:

- **Python 3.10+**: Baixar em https://www.python.org/
  - ✅ Na instalação, marque "Add Python to PATH"
  - Verificar: `python --version`

- **Node.js LTS**: Baixar em https://nodejs.org/
  - Vem com `npm` incluído
  - Verificar: `node --version` e `npm --version`

---

## 🌐 Acessar o Projeto

Após executar o script:

- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:8000

O navegador abrirá automaticamente no frontend.

---

## 🧪 Testar a Correção (Resultado dos Quizzes)

1. Faça **login** ou **cadastro**
2. Vá para **"Quizzes"** no menu
3. Selecione qualquer quiz e clique em **"Fazer Quiz"**
4. Responda todas as questões
5. Clique em **"Concluir Quiz"**
6. **Você verá a tela de resultado com:**
   - ✅ Cada questão respondida
   - ✅ Sua resposta vs. resposta correta
   - ✅ Explicação de cada questão
   - ✅ Funciona para aprovado E reprovado

---

## 🛑 Parar os Servidores

### Opção 1: Fechar Janelas
- Feche a janela do **Python** (backend)
- Feche a janela do **Node** (frontend)

### Opção 2: PowerShell
```powershell
Get-Process python,node | Stop-Process -Force
```

---

## 🔧 Problemas Comuns

### "Python não foi encontrado"
- Python não está instalado ou não está no PATH
- Solução: Instale Python 3.10+ de https://www.python.org/
- Na instalação, marque ✅ "Add Python to PATH"

### "npm não foi encontrado"
- Node.js não está instalado
- Solução: Instale Node.js LTS de https://nodejs.org/

### "Porta 5173 já está em uso"
- Outro processo está usando a porta
- Solução:
  ```powershell
  Get-Process -Name node | Stop-Process -Force
  # Depois rode o script novamente
  ```

### Frontend não carrega
- Limpe o cache: `Ctrl+Shift+Delete`
- Recarregue: `F5` ou `Ctrl+R`
- Reinicie o navegador

### Backend retorna erro 404 na raiz
- Normal! Django não tem rota na raiz `/`
- Use `/admin` para acessar o painel de administração

---

## 📚 Documentação Técnica

- `SETUP_RUN_PROJECT.md` - Instruções detalhadas de setup
- `BUGFIX_LOG.md` - O que foi corrigido (detalhes técnicos)
- `RUNNING_NOW.md` - Status atual do projeto

---

## 📞 Suporte

Se tiver problemas:

1. Verifique se Python e Node estão instalados
2. Verifique se as portas 5173 e 8000 estão livres
3. Limpe cache do navegador
4. Reinicie o computador se persistir

---

**Aproveite! 🎉**
