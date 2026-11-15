# Contato por e-mail no site (design curto)

Data: 2026-11-15. Aprovado em chat pelo usuário ("Vamos de A!").

## Intenção
Deixar o site da PEOPLEIA mais profissional e com um canal de contato só para empresas: e-mail no domínio, sem telefone.

## Decisões do usuário
- O +55 11 99506-3205 fica só para os holerites (API do WhatsApp) e sai do site. Sem ícone de WhatsApp.
- Endereço de contato: `contato@peopleia.com.br`.
- Caixa de e-mail de verdade (enviar como PEOPLEIA) fica para depois; até lá, redirecionamento gratuito (ImprovMX) de `contato@` para `marcosgaspar@outlook.com`, só recebimento.
- Nome empresarial "MARCOS PAULO GASPAR" continua no site.

## Abordagens consideradas
- Quadro com link `mailto:` (escolhida): sem script nem serviço de terceiros, mantém as regras do `check.sh` e a política de privacidade.
- Formulário na página: exigiria serviço externo e mais um operador de dados; descartado.
- Provedor de e-mail completo (Microsoft 365, Zoho, Google): adiado pelo usuário. AWS WorkMail descartado (encerra em 31/03/2027, sem clientes novos).

## O que muda
- `index.html`: sai a linha Telefone e a linha E-mail dos dados; entra o quadro "Fale com a PEOPLEIA" (texto "Atendimento exclusivo para empresas.", endereço e botão "Enviar e-mail" com `mailto:contato@peopleia.com.br?subject=Contato%20pelo%20site`).
- `privacidade/index.html`: os dois `marcosgaspar@outlook.com` viram `contato@peopleia.com.br`.
- `check.sh`: exige o e-mail novo, proíbe `outlook.com` e qualquer telefone.

## Restrição de ordem
O push do site só acontece depois que o redirecionamento estiver funcionando (e-mail de teste recebido no Outlook), para nenhum contato ou pedido LGPD voltar com erro.

## DNS (registro.br, modo avançado)
- MX `peopleia.com.br` → `mx1.improvmx.com` prioridade 10, `mx2.improvmx.com` prioridade 20.
- TXT `peopleia.com.br` → `v=spf1 include:spf.improvmx.com ~all` (trocado quando houver caixa de verdade).
- Conferir no painel do ImprovMX os valores exatos antes de criar.
