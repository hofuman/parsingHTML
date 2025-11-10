# 🧠 PARSINGZ — Ferramenta de Parsing HTML em Bash

Uma ferramenta simples e eficiente desenvolvida em **Bash** para realizar **parsing de HTML**, extrair links de um site e resolver seus **domínios e endereços IP** automaticamente.  
Ideal para quem quer estudar **automação**, **coleta de dados (scraping leve)** ou **reconhecimento de subdomínios** sem depender de bibliotecas externas.

---

## 🚀 Funcionalidades

- Faz o **download** do HTML de um domínio informado.
- Extrai todos os links (`href`) encontrados na página.
- Limpa e organiza os resultados em uma lista única.
- Resolve **endereços DNS e IPs** de cada domínio encontrado.
- Mostra o progresso em tempo real durante o processamento.
- Exibe os resultados de forma clara e colorida no terminal.

---

## 🧩 Requisitos

- Distribuição **Linux** (testado no Kali, Ubuntu e Debian).
- Ferramentas básicas de terminal:
  - `bash`
  - `wget`
  - `grep`
  - `awk`
  - `host`
  - `uniq`

> 💡 Todos esses comandos vêm pré-instalados em distribuições baseadas em Debian/Kali.

---

## ⚙️ Como usar

1. Clone o repositório:
   ```bash
   git clone https://github.com/hofuman/parsingz.git
   cd parsingz
