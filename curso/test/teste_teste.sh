#!/bin/bash
# Teste automatizado para o programa COBOL teste.cob

PROG="$(dirname "$0")/../bin/teste"
ENTRADA="Joao"
SAIDA_ESPERADA="O nome digitado foi: Joao"

# Executa o programa, envia a entrada e captura a saída
RESULTADO=$(echo "$ENTRADA" | $PROG | grep "O nome digitado foi:")

# Remove espaços à direita para comparação
RESULTADO_TRIM=$(echo "$RESULTADO" | sed 's/[[:space:]]*$//')
SAIDA_ESPERADA_TRIM=$(echo "$SAIDA_ESPERADA" | sed 's/[[:space:]]*$//')

if [ "$RESULTADO_TRIM" = "$SAIDA_ESPERADA_TRIM" ]; then
  echo "[OK] Teste passou: Saída correta."
  exit 0
else
  echo "[FALHA] Teste falhou: Saída inesperada."
  echo "Saída obtida: $RESULTADO"
  exit 1
fi
