# Monorepo — Frontend + Backend (deploy único)

Este repositório reúne o `frontend` e o `backend` e contém um Dockerfile que constrói ambos e roda um único container com:
- **Nginx** servindo os arquivos estáticos do frontend (`/`)
- **Backend** (Node) atendendo em `http://127.0.0.1:3000` e o Nginx faz proxy para `/api`

## Comandos locais

Pré-requisitos: `pnpm` instalado.

- Instalar dependências (raiz):

  pnpm install

- Rodar em modo de desenvolvimento (ambos com 1 comando):

  pnpm run dev

  Isso usa `concurrently` para abrir o `frontend` (Vite) e o `backend` (tsx watch).

## Testar com Docker (produção local)

Pré-requisito: `docker` instalado.

- Construir imagem:

  docker build -t monorepo-app .

- Rodar (mapeia a porta 8080):

  docker run --rm -p 8080:8080 monorepo-app

- Acesse: http://localhost:8080 (frontend). Endpoints da API ficam em http://localhost:8080/api/...

> Observação: eu tentei rodar o build localmente, mas `docker` não está disponível no ambiente atual — se quiser, posso ajudar com os logs quando você rodar esses comandos.

## Deploy no Fly.io

Pré-requisitos: `flyctl` (veja https://fly.io/docs/getting-started/).

1. Faça login: `flyctl auth login`
2. Inicialize o app (ou crie um novo) e defina o nome no `fly.toml`:

   flyctl launch --name your-app-name --no-deploy

3. Confirme que `fly.toml` contém `internal_port = 8080` (já incluso por padrão).
4. Faça deploy:

   flyctl deploy

O deploy usa o `Dockerfile` do repositório para construir a imagem e rodar no ambiente Fly.

---

Se quiser, eu posso:
- Ajudar a ajustar o `fly.toml` com variáveis de ambiente (ex: DB),
- Remover a necessidade de Docker local (usar `pack` ou builders),
- Criar um arquivo de CI para automatizar builds e deploys.
