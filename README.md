# 🐳 Prática Laboratorial com Docker & CI/CD (Front-end)

Este repositório faz parte das práticas laboratoriais da FAP 2026.2. O objetivo principal foi aplicar conceitos de conteinerização com Docker e estruturar uma esteira automatizada de Integração e Entrega Contínua (CI/CD) utilizando o GitHub Actions e DockerHub.

## 🚀 Tecnologias Utilizadas

* **Front-end:** Node.js (Vite + React)
* **Conteinerização:** Docker & Docker Compose
* **Servidor Web:** Nginx (para servir os arquivos estáticos compilados)
* **Automação (CI/CD):** GitHub Actions
* **Registro de Containers:** DockerHub

---

## ⚙️ Estrutura de CI/CD (GitHub Actions)

O projeto adota o modelo de **Trunk-Based Development**, utilizando duas esteiras automatizadas distintas localizadas na pasta `.github/workflows/`:

### 1. Integração Contínua (`ci.yml`)
* **Gatilho:** Disparado automaticamente em qualquer **Pull Request** direcionado para a branch `main`.
* **Função:** Realiza a análise estática e validação do `Dockerfile` (via Linter Hadolint) e testa se o build multi-stage compila os arquivos do Vite sem erros. Garante que nenhum código quebrado entre no tronco principal.

### 2. Entrega Contínua (`cd.yml`)
* **Gatilho:** Disparado automaticamente após o **Push/Merge** bem-sucedido na branch `main`.
* **Função:** Realiza a autenticação segura no *DockerHub* através de *GitHub Environments (`dockerhub`)*, compila a imagem utilizando cache avançado de camadas para máxima performance, e publica a imagem final com as tags `latest` e `build-${{ github.run_number }}`.

---

## 📁 Detalhes de Conteinerização

O ambiente foi desenhado utilizando boas práticas de mercado:
* **Multi-stage Build:** O `Dockerfile` utiliza uma camada temporária de Node para compilar os arquivos e uma imagem final baseada em `nginx:alpine` extremamente leve, contendo apenas os arquivos estáticos e o arquivo customizado `nginx.conf`.
* **External Network:** O arquivo `docker-compose.yml` está configurado para se conectar à rede externa `app-network`, permitindo futura comunicação simplificada com containers de Back-end.

- 📦 **Backend:** Gerenciado separadamente no repositório [api-node-dockerpractice](https://github.com/DevAugustomelo/api-node-dockerpractice).


