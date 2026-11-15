# Site provisório da PEOPLEia: desenho

Data: 2026-11-14

## Por quê
A Meta precisa verificar o portfólio PEOPLEia para liberar o número real do WhatsApp, usado no envio de holerites das unidades UTF. A verificação compara o site com os dados do portfólio. Além disso, o app do WhatsApp exige o link de uma Política de Privacidade para sair do modo de desenvolvimento.

## Objetivos
- Comprovar que a PEOPLEia existe, com razão social, CNPJ, endereço, telefone e e-mail idênticos ao cartão CNPJ e ao portfólio da Meta.
- Publicar a Política de Privacidade em `/privacidade`, cobrindo o tratamento de dados de colaboradores das empresas clientes (nome, CPF, celular, holerite) pela PEOPLEia como operadora (LGPD), o envio por WhatsApp, a guarda (PDF por 30 dias, relatório de entrega por 24 meses) e o contato para os direitos do titular.

## Fora do escopo
- O site completo da PEOPLEia, que virá depois, em outro projeto.
- Formulários, login e coleta de dados no site.

## O que não pode acontecer
- Dados divergentes do cartão CNPJ, porque fazem a verificação falhar.
- Nomes de colaboradores ou de unidades no site.

## Abordagens
- **A. HTML estático no GitHub Pages (escolhida):** custo zero, HTTPS automático, sem créditos do Lovable e fácil de substituir apontando o domínio para outro lugar.
- B. Projeto novo no Lovable: consome créditos, o domínio próprio exige plano pago e é exagerado para uma página. Fica para o site completo.
- C. Página dentro do fapgenerator: descartada, porque mistura a PEOPLEia com o sistema da UTF.

## Desenho
- Repositório próprio `peopleia-site`, fora do fapgenerator, com `index.html`, `privacidade/index.html`, um CSS embutido e o arquivo `CNAME` com o domínio.
- A página inicial tem nome, uma frase do que a empresa faz (consultoria e sistemas de RH/DP), os dados legais, o contato e um link para a privacidade.
- Visual sóbrio, em português, legível no celular e sem scripts nem fontes externas.
- O domínio fica no registro.br, com registros A e AAAA do GitHub Pages no domínio raiz, CNAME em `www` e "Enforce HTTPS" ligado.

## Dados (fornecidos pelo usuário em 2026-11-14)
- Domínio: peopleia.com.br
- Nome empresarial: Marcos Paulo Gaspar ME (o portfólio da Meta mostra "MARCOS PAULO GASPAR" e precisa ser igualado)
- Endereço: Rua Gaspar Coqueiro, nº 44, São Paulo/SP, CEP 05763-390 (o CEP vem do portfólio; falta o bairro)
- Telefone: +55 11 94276-8966 (do portfólio)
- E-mail: marcosgaspar@outlook.com (provisório, até existir e-mail no domínio)
- Frase: "Consultoria e sistemas de gestão de RH e Departamento Pessoal."
- CNPJ: pendente

## Decisões minhas (corrigíveis)
- O texto da política é um modelo que eu escrevo. O ideal é que um advogado revise antes de ligar o número real.
- Sem Google Analytics nem cookies, o que dispensa o aviso de cookies.
