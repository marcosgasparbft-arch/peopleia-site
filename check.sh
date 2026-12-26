#!/usr/bin/env bash
# Confere se as páginas trazem os dados exatos do cartão CNPJ e nada externo.
cd "$(dirname "$0")"
falhas=0
tem() { grep -qF -- "$2" "$1" 2>/dev/null || { echo "FALTA em $1: $2"; falhas=1; }; }
nao_tem() { if grep -qiE -- "$2" "$1" 2>/dev/null; then echo "PROIBIDO em $1: $2"; falhas=1; fi; }

NOME='MARCOS PAULO GASPAR'
CNPJ='42.872.073/0001-13'
EMAIL='contato@peopleia.com.br'

for f in index.html privacidade/index.html; do
  [ -f "$f" ] || { echo "ARQUIVO AUSENTE: $f"; falhas=1; continue; }
  tem "$f" 'lang="pt-BR"'
  tem "$f" '<meta name="viewport" content="width=device-width, initial-scale=1">'
  tem "$f" "$NOME"
  tem "$f" "$CNPJ"
  tem "$f" "$EMAIL"
  nao_tem "$f" '<script'
  nao_tem "$f" 'src="https?:'
  nao_tem "$f" '<link[^>]+https?:'
  nao_tem "$f" '@import'
  nao_tem "$f" 'Gaspar ME'
  nao_tem "$f" 'outlook\.com'
  nao_tem "$f" 'tel:|\+55'
  nao_tem "$f" 'UTF([^-]|$)|Rio Claro|Limeira'
done

tem index.html 'PEOPLEIA'
tem index.html 'Consultoria e sistemas de gestão de RH e Departamento Pessoal.'
tem index.html 'Rua Gaspar Coqueiro, nº 44'
tem index.html 'Jardim Piracuama'
tem index.html 'São Paulo/SP'
tem index.html 'CEP 05763-390'
tem index.html 'Fale com a PEOPLEIA'
tem index.html 'Atendimento exclusivo para empresas.'
tem index.html 'mailto:contato@peopleia.com.br?subject=Contato%20pelo%20site'
tem index.html 'href="privacidade/"'

for t in WhatsApp '10 dias' '24 meses' operador LGPD controlador '25/12/2026' \
         'nossos servidores' 'Exclusão de dados' 'até 15 dias' 'fora do Brasil' 'não são lidas'; do
  tem privacidade/index.html "$t"
done
# O PDF fica 10 dias (decisão de 25/12/2026); o prazo antigo não pode sobrar.
nao_tem privacidade/index.html '30 dias'
# A regra da senha vai só na mensagem ao colaborador, nunca em página pública.
nao_tem privacidade/index.html 'dígitos do CPF'
# O número recebe mensagens (webhook); dizer que não recebe é falso.
nao_tem privacidade/index.html 'não recebe respostas'

[ "$(tr -d '\r\n ' < CNAME 2>/dev/null)" = 'peopleia.com.br' ] || { echo "CNAME deve conter peopleia.com.br"; falhas=1; }

[ $falhas -eq 0 ] && echo "OK: tudo conferido"
exit $falhas
