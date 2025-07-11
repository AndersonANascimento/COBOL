

---
# COBOL Knowledge Showcase

> Demonstração prática de domínio em COBOL, incluindo organização de projetos, compilação, uso de COPYBOOKs, módulos e automação de testes.

## Objetivo
Este repositório tem como foco expor boas práticas, padrões e técnicas de desenvolvimento COBOL, servindo como portfólio técnico e referência para profissionais e empresas.

## Estrutura do Projeto

- **src/**: Programas principais (`.CBL`, `.cob`)
- **copybook/**: COPYBOOKs para estruturas compartilhadas (`.CPY`)
- **bin/**: Executáveis gerados
- **contexto/**: Documentação de padrões e formatação


## Exemplos de Programas e Boas Práticas

- Uso de funções internas COBOL para registrar data/hora de compilação e execução:
  ```cobol
  MOVE FUNCTION WHEN-COMPILED TO WS-COMPILED-DT
  MOVE FUNCTION CURRENT-DATE  TO WS-EXEC-DT
  DISPLAY "Compilado: " WS-COMP-DD "/" WS-COMP-MM "/" WS-COMP-YYYY
  DISPLAY "Hora compilacao: " WS-COMP-HH ":" WS-COMP-MIN ":" WS-COMP-SS
  DISPLAY "Executado: " WS-EXEC-DD "/" WS-EXEC-MM "/" WS-EXEC-YYYY
  DISPLAY "Hora execucao: " WS-EXEC-HH ":" WS-EXEC-MIN ":" WS-EXEC-SS
  ```
- Consulte o arquivo `src/testfunc.cob` para um exemplo completo de boas práticas de exibição e formatação.

## Exemplos de Compilação

### Compilar programa principal
```bash
cobc -x -o bin/PGMENULS src/PGMENULS.CBL
```

### Compilar módulo (DLL)
```bash
cobc -m -o bin/PGCALC01 src/PGCALC01.CBL
```

### Compilar com link estático de DLL
```bash
cobc -x -o bin/PGMENULS src/PGMENULS.CBL bin/PGCALC01.so
```

### Definir diretório de COPYBOOKs
```bash
export COB_COPY_DIR=/mnt/c/Desenvolvimento/COBOL/curso/lib/
```

### Exemplo: compilar e executar programa com COPY e CALL
```bash
cobc -x -o bin/PGLEIAUT src/PGLEIAUT.CBL bin/PGCALC01.so
clear; ./bin/PGLEIAUT
```

## Testes Automatizados
Testes são realizados via scripts Bash que simulam entradas e validam saídas dos programas. Veja exemplos em `curso/teste_teste.sh`.

## Referências e Contato
- [formato_cobol_prg.md](../contexto/formato_cobol_prg.md): Padrões de formatação COBOL
- Dúvidas, sugestões ou oportunidades: anderson.nascimento.dev@gmail.com
