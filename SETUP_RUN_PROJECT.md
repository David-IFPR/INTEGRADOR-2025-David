# Instruções para baixar e rodar o projeto

Este documento descreve o que é necessário baixar/instalar e os comandos para executar o backend (Django) e o frontend (Vite/React) neste projeto no Windows (PowerShell). Também inclui instruções alternativas usando `docker-compose`.

**Resumo das ferramentas necessárias:**
- **Python 3.10+**: para o backend (Django). Baixar em https://www.python.org/
- **pip**: vem com Python; será usado para instalar dependências do backend.
- **Node.js (LTS)** com `npm`: para o frontend. Baixar em https://nodejs.org/
- **wkhtmltopdf**: necessário para `pdfkit` se o projeto gerar PDFs (instalar o binário e adicionar ao `PATH`). https://wkhtmltopdf.org/
- **Docker & Docker Compose** (opcional): para rodar tudo via containers. https://www.docker.com/

Ports padrão usados:
- Backend Django: `8000`
- Frontend Vite: `5173`

---

## Opção A — Instalar localmente (PowerShell)

1) Abra o PowerShell e vá para a pasta do backend:

```
cd C:\Users\david\Downloads\projeto-Integrador-2025-main (1)\projeto-Integrador-2025-main\backend
```

2) (Recomendado) Crie e ative um virtualenv:

```
python -m venv .venv
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force  # apenas se necessário para permitir execução de scripts
.\.venv\Scripts\Activate.ps1
```

3) Atualize o `pip` e instale dependências do backend:

```
python -m pip install --upgrade pip
pip install -r requirements.txt
```

Nota importante: o `requirements.txt` contém `pdfkit`; para que `pdfkit` funcione é preciso instalar o binário `wkhtmltopdf` e adicioná-lo ao `PATH` do Windows.

4) Aplique migrations e (opcional) crie superuser:

```
python manage.py migrate
python manage.py createsuperuser   # opcional
```

5) Inicie o servidor Django (backend):

```
python manage.py runserver 0.0.0.0:8000
```

O backend ficará disponível em `http://localhost:8000`.

6) Frontend — abra um novo terminal PowerShell e vá para a pasta `frontend`:

```
cd C:\Users\david\Downloads\projeto-Integrador-2025-main (1)\projeto-Integrador-2025-main\frontend
```

7) Instale dependências do frontend e inicie:

```
npm install
npm run dev
```

ou, para permitir acesso de outras máquinas na rede (conforme `docker-compose`):

```
npm run dev -- --host 0.0.0.0
```

O Vite geralmente abre em `http://localhost:5173`.

---

## Opção B — Usando Docker (recomendado para evitar instalar tudo localmente)

Pré-requisitos: Docker Desktop instalado e em execução.

Na raiz do projeto, rode:

```
cd "C:\Users\david\Downloads\projeto-Integrador-2025-main (1)\projeto-Integrador-2025-main"
docker-compose up --build
```

Isso criará e iniciará os serviços definidos em `docker-compose.yml`:
- `django` expõe a porta `8000`
- `react` (frontend) expõe `5173`

Para parar e remover containers:

```
docker-compose down
```

---

## Observações e troubleshooting
- Se o PowerShell impedir a ativação do `venv` por causa de políticas de execução, rode `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force` em uma sessão com privilégios adequados.
- Se `wkhtmltopdf` não estiver funcionando, instale a versão Windows e adicione o caminho do executável ao `PATH`, depois reinicie o terminal.
- Caso haja erros de CORS entre frontend/back, verifique `django-cors-headers` configurações em `devquiz/settings.py`.
- Se preferir, eu posso executar os comandos de instalação aqui (pip / npm) e tentar subir os servidores — me avise se quer que eu rode os passos automaticamente.

---

## Lista de downloads feitos/necessários
- Python 3.10+ (instalar a partir de python.org)
- Node.js LTS (inclui `npm`) (nodejs.org)
- wkhtmltopdf (se usar PDF via `pdfkit`)
- Docker Desktop (opcional)

---

Se quiser que eu execute a instalação e suba os servidores agora no seu ambiente, diga "Execute" e eu tentarei rodar os comandos aqui (posso falhar se o ambiente não tiver Node, Python ou permissões de rede). Caso prefira, eu também posso gerar um script `.ps1` que você possa rodar localmente.
