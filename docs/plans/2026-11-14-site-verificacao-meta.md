# Site provisório da PEOPLEia: plano de implementação

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** publicar em https://peopleia.com.br uma página institucional e a página `/privacidade`, para a verificação da Meta.

**Architecture:** HTML estático, sem build e sem scripts, com CSS embutido em cada página. A conferência é um script bash que valida conteúdo obrigatório e proibido. O site fica hospedado no GitHub Pages, com o domínio no registro.br.

**Tech Stack:** HTML5, CSS, bash (check), git, GitHub Pages.

**Spec:** `docs/2026-11-14-site-verificacao-meta-design.md`

## Global Constraints
- Dados copiados exatamente:
  - Nome empresarial: `Marcos Paulo Gaspar ME`
  - CNPJ: pendente; o usuário vai informar
  - Endereço: `Rua Gaspar Coqueiro, nº 44`, bairro pendente, `São Paulo/SP`, `CEP 05763-390`
  - Telefone: `+55 11 94276-8966`
  - E-mail: `marcosgaspar@outlook.com`
  - Frase: `Consultoria e sistemas de gestão de RH e Departamento Pessoal.`
- Nome fantasia exibido: `PEOPLEia`.
- Idioma `pt-BR`. Nenhum `<script>`, nenhuma fonte, CSS ou imagem externa, nenhum cookie.
- Nenhum nome de colaborador ou de unidade da UTF.
- `<meta name="viewport" content="width=device-width, initial-scale=1">` em todas as páginas.

## Review Focus
- Divergência entre os dados do site e o cartão CNPJ (maiúsculas, "nº", CEP com hífen): o check compara strings exatas.
- O link para a privacidade tem que funcionar tanto em `/privacidade` quanto em `/privacidade/`: usar a pasta `privacidade/index.html` e link relativo `privacidade/`.
- Leitura no celular (320px) sem rolagem horizontal: `max-width` com `padding: 0 16px`, e nenhuma largura fixa.
- Endereço e telefone visíveis como texto, não como imagem, para o robô da Meta conseguir ler.
- Domínio sem HTTPS: o Pages só emite certificado depois que o DNS propaga, e "Enforce HTTPS" só pode ser ligado depois disso.

---

### Task 1: Páginas e conferência

**Files:**
- Create: `index.html`, `privacidade/index.html`, `CNAME`, `check.sh`

**Interfaces:**
- Produces: `bash check.sh` sai com código 0 quando tudo está ok, ou com 1 e a lista do que falhou.

- [ ] **Step 1: Escrever `check.sh`.** Para `index.html`, confere a presença exata de cada dado das Global Constraints e de `href="privacidade/"`. Para `privacidade/index.html`, confere o nome empresarial, o CNPJ, o e-mail, `WhatsApp`, `30 dias`, `24 meses`, `operador` e `LGPD`. Em ambos, confere `lang="pt-BR"` e a meta viewport, e a ausência de `<script`, de `src="http` e de `<link` com `http`. Confere também que `CNAME` contém exatamente `peopleia.com.br`.
- [ ] **Step 2: Rodar `bash check.sh`.** Esperado: FAIL, porque os arquivos ainda não existem.
- [ ] **Step 3: Criar `index.html`.** Cabeçalho com PEOPLEia e a frase. Seção "Dados da empresa" com nome empresarial, CNPJ, endereço completo, telefone e e-mail. Rodapé com o link "Política de Privacidade". Título: `PEOPLEia`.
- [ ] **Step 4: Criar `privacidade/index.html`.** Seções: quem somos (a controladora é a empresa empregadora e a PEOPLEia é a operadora); dados tratados (nome, CPF, celular, holerite); finalidade (entrega do holerite por WhatsApp); compartilhamento (Meta/WhatsApp como canal); proteção do PDF com senha (os 4 primeiros dígitos do CPF); guarda (PDF por 30 dias, relatório de entrega por 24 meses); direitos do titular e contato; data de atualização 14/11/2026. Mais um link de volta para `/`.
- [ ] **Step 5: Criar `CNAME`** com `peopleia.com.br`.
- [ ] **Step 6: Rodar `bash check.sh`.** Esperado: exit 0. Abrir as páginas no navegador em largura de 320px, sem rolagem horizontal.
- [ ] **Step 7: Commit.** Rodar `git init`, `git add .` e `git commit -m "Site provisório da PEOPLEia"`.

### Task 2: Publicação e domínio

- [ ] **Step 1:** o usuário cria o repositório público vazio `peopleia-site` no GitHub (ou pelo `gh repo create`, se o CLI for instalado). Rodar `git remote add origin …` e `git push -u origin main`.
- [ ] **Step 2:** em Settings → Pages, escolher "Deploy from a branch", com `main` e `/ (root)`, e preencher o domínio personalizado `peopleia.com.br`.
- [ ] **Step 3:** no registro.br, em DNS do domínio, criar registros A para `185.199.108.153`, `.109.153`, `.110.153` e `.111.153`, registros AAAA para `2606:50c0:8000::153`, `8001::153`, `8002::153` e `8003::153`, e um CNAME `www` apontando para `<usuario>.github.io`.
- [ ] **Step 4:** rodar `nslookup peopleia.com.br`. Esperado: os 4 IPs do GitHub.
- [ ] **Step 5:** quando o certificado sair, ligar "Enforce HTTPS". Rodar `curl -sI https://peopleia.com.br/privacidade/`. Esperado: `HTTP/2 200`.
- [ ] **Step 6:** trocar o Site do portfólio PEOPLEia para `https://peopleia.com.br`, e o nome legal para `Marcos Paulo Gaspar ME`, igual ao cartão CNPJ.
