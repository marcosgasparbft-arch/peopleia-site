# Contato por e-mail no site — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Trocar telefone e e-mail pessoal do site por um quadro "Fale com a PEOPLEIA" com `contato@peopleia.com.br`, publicado só depois de o redirecionamento funcionar.

**Architecture:** Site estático (GitHub Pages), HTML+CSS inline, sem scripts. A conferência é o `check.sh` (teste do projeto). Redirecionamento de e-mail pelo ImprovMX, configurado pelo usuário no painel e no DNS do registro.br.

**Tech Stack:** HTML, CSS, bash (`check.sh`), git, DNS.

**Spec:** `docs/2026-11-15-contato-email-design.md`

## Global Constraints
- Endereço: `contato@peopleia.com.br`; link `mailto:contato@peopleia.com.br?subject=Contato%20pelo%20site`.
- Textos do quadro: título "Fale com a PEOPLEIA", linha "Atendimento exclusivo para empresas.", botão "Enviar e-mail".
- Nenhum telefone e nenhum `outlook.com` em página pública.
- Continuam valendo as regras atuais do `check.sh` (sem `<script`, sem recursos externos, nome empresarial MARCOS PAULO GASPAR, CNPJ).
- Push só depois do e-mail de teste chegar ao Outlook.

## Review Focus
- Celular estreito (≤480px): o quadro e o botão não podem estourar a largura (16px de margem lateral, sem rolagem horizontal).
- Tema escuro: botão legível com as cores de `--marca`/`--card`.
- Link `mailto` com assunto codificado (`%20`), não com espaço cru.
- `privacidade/` mantém o assunto "Exclusão de dados" no pedido de exclusão, só troca o endereço.
- E-mail para `contato@` sem redirecionamento ativo volta com erro: por isso a ordem DNS → teste → push.

---

### Task 1: Quadro de contato e troca do e-mail

**Files:**
- Modify: `check.sh`, `index.html`, `privacidade/index.html`

- [ ] **Step 1: Atualizar o teste (`check.sh`)**: `EMAIL='contato@peopleia.com.br'`; trocar `tem index.html '+55 11 99506-3205'` por `tem index.html 'Fale com a PEOPLEIA'`, `tem index.html 'Atendimento exclusivo para empresas.'` e `tem index.html 'mailto:contato@peopleia.com.br?subject=Contato%20pelo%20site'`; nas duas páginas `nao_tem "$f" 'outlook\.com'` e `nao_tem "$f" 'tel:|\+55'`.
- [ ] **Step 2: Rodar `bash check.sh`** — esperado: falhas (FALTA contato@…, PROIBIDO outlook/tel).
- [ ] **Step 3: `index.html`**: remover linhas Telefone e E-mail do `<dl>`; acrescentar depois da `section` de dados uma `section aria-labelledby="contato"` com `h2#contato` "Fale com a PEOPLEIA", o parágrafo, o endereço como link e o botão (`a.botao` com o `mailto` acima); CSS do botão no `<style>` existente, `margin-top` entre as seções.
- [ ] **Step 4: `privacidade/index.html`**: os dois `marcosgaspar@outlook.com` (href e texto) → `contato@peopleia.com.br`.
- [ ] **Step 5: Rodar `bash check.sh`** — esperado: `OK: tudo conferido`.
- [ ] **Step 6: Commit** `git commit -m "Contato por e-mail (contato@peopleia.com.br) e sem telefone"` (sem push).

### Task 2: Redirecionamento e publicação (com o usuário)

- [ ] **Step 1:** Usuário cria conta no ImprovMX, adiciona `peopleia.com.br` e o alias `contato` → `marcosgaspar@outlook.com`.
- [ ] **Step 2:** Usuário cria no registro.br os MX (`mx1.improvmx.com` 10, `mx2.improvmx.com` 20) e o TXT SPF que o painel indicar.
- [ ] **Step 3:** Conferir: `nslookup -type=MX peopleia.com.br a.sec.dns.br` mostra os dois MX; painel do ImprovMX mostra domínio ativo.
- [ ] **Step 4:** Usuário envia e-mail de teste para `contato@peopleia.com.br` de outra conta e confirma que chegou no Outlook (olhar também o lixo eletrônico).
- [ ] **Step 5:** Push; conferir `curl -s https://peopleia.com.br/ | grep -c 'contato@peopleia.com.br'` ≥ 1 e nenhum `99506` na página.
