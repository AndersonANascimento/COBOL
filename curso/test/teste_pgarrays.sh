#!/bin/bash
# Teste automatizado para PGARRAYS - verifica execução e saída básica

PROG="$(dirname "$0")/../bin/PGARRAYS"

 # Teste 1: Array dinâmico - entrada válida
# Simula: 3 prestações de 100,00 e sai dos menus seguintes
ENTRADA1=$'3\n100\nS\nS\n'
SAIDA_ESPERADA1="Nº PARC   VALOR"

RESULTADO1=$(echo -e "$ENTRADA1" | $PROG | grep "$SAIDA_ESPERADA1")

if [ "$RESULTADO1" = "$SAIDA_ESPERADA1" ]; then
  echo "[OK] Teste 1: Array dinâmico - saída correta."
else
  echo "[FALHA] Teste 1: Array dinâmico - saída inesperada."
  echo "Saída obtida: $RESULTADO1"
fi

# Teste 2: Array dinâmico - entrada inválida e sai dos menus seguintes
ENTRADA2=$'20\nS\nS\n'
SAIDA_ESPERADA2="Nº de prestações inválido!"
RESULTADO2=$(echo -e "$ENTRADA2" | $PROG | grep "$SAIDA_ESPERADA2")

if [ "$RESULTADO2" = "$SAIDA_ESPERADA2" ]; then
  echo "[OK] Teste 2: Validação de entrada inválida."
else
  echo "[FALHA] Teste 2: Validação de entrada inválida."
  echo "Saída obtida: $RESULTADO2"
fi

# Teste 3: Bidimensional - todos os dias da semana possuem 1 evento
# Simula: menu bidimensional, 1 evento para cada dia, nomes dos eventos e saída dos menus
ENTRADA3=$'S\n1\nEventoSegunda\n1\nEventoTerca\n1\nEventoQuarta\n1\nEventoQuinta\n1\nEventoSexta\n1\nEventoSabado\n1\nEventoDomingo\nS\nS\n'
SAIDA_ESPERADA3="SEGUNDA: EventoSegunda"
RESULTADO3=$(echo -e "$ENTRADA3" | $PROG | grep "$SAIDA_ESPERADA3")

if [ "$RESULTADO3" = "$SAIDA_ESPERADA3" ]; then
  echo "[OK] Teste 3: Bidimensional - todos os dias com 1 evento."
else
  echo "[FALHA] Teste 3: Bidimensional - saída inesperada."
  echo "Saída obtida: $RESULTADO3"
fi
