
# COBOL Knowledge Showcase

> Demonstração prática e didática de domínio em COBOL, com foco em organização de projetos, padrões de codificação, uso de COPYBOOKs, modularização, automação de testes e documentação.

---

## Objetivo

Este repositório serve como portfólio técnico e referência para profissionais, estudantes e empresas que desejam conhecer boas práticas, padrões e técnicas modernas de desenvolvimento COBOL.

---

## Estrutura do Projeto

```
curso/
  src/        # Programas principais (.CBL, .cob)
  copybook/   # COPYBOOKs para estruturas compartilhadas (.CPY)
  bin/        # Executáveis gerados
  test/       # Scripts de teste automatizado
contexto/
  formato_cobol_prg.md  # Guia de formatação e padrões COBOL
README.md
```

---

## Padrões e Boas Práticas

- **Formato COBOL**: Respeito ao limite de 72 caracteres por linha, uso correto das áreas A/B e comentários conforme o padrão tradicional. Veja detalhes em [`contexto/formato_cobol_prg.md`](contexto/formato_cobol_prg.md).
- **COPYBOOKs**: Estruturas de dados compartilhadas para padronização e reutilização.
- **Funções internas**: Uso de `FUNCTION WHEN-COMPILED` e `FUNCTION CURRENT-DATE` para registrar datas de compilação e execução.
- **Exemplo de exibição de datas**:
  ```cobol
  DISPLAY "Compilado: " WS-COMP-DD "/" WS-COMP-MM "/" WS-COMP-YYYY
  DISPLAY "Hora compilacao: " WS-COMP-HH ":" WS-COMP-MIN ":" WS-COMP-SS
  DISPLAY "Executado: " WS-EXEC-DD "/" WS-EXEC-MM "/" WS-EXEC-YYYY
  DISPLAY "Hora execucao: " WS-EXEC-HH ":" WS-EXEC-MIN ":" WS-EXEC-SS
  ```
- **Exemplo completo**: Consulte [`curso/src/testfunc.cob`](curso/src/testfunc.cob) para um programa modelo.

---

## Compilação e Execução

### Compilar um programa principal

```bash
cobc -x -o curso/bin/NOME_PROGRAMA curso/src/NOME_PROGRAMA.CBL
```

### Compilar um módulo (DLL)

```bash
cobc -m -o curso/bin/NOME_MODULO curso/src/NOME_MODULO.CBL
```

### Compilar com link estático de DLL

```bash
cobc -x -o curso/bin/NOME_PROGRAMA curso/src/NOME_PROGRAMA.CBL curso/bin/NOME_MODULO.so
```

### Definir diretório de COPYBOOKs

```bash
export COB_COPY_DIR=$(pwd)/curso/copybook
```

### Executar um programa

```bash
./curso/bin/NOME_PROGRAMA
```

---

## Testes Automatizados

Os testes são realizados via scripts Bash que simulam entradas e validam as saídas dos programas, facilitando a verificação de comportamento esperado. Exemplo de script: [`curso/teste_teste.sh`](curso/teste_teste.sh).

---

## Exemplos de Programas

- **COMANDSD**: Estruturas de decisão combinadas.
- **PGLEIAUT**: Exemplo de uso de COPYBOOK e chamada de módulo.
- **testfunc.cob**: Demonstração de boas práticas de exibição e formatação.
- **BOOKLOUT.CPY**: COPYBOOK de exemplo para operações aritméticas.

---

## Referências

- [Guia de Formatação COBOL](contexto/formato_cobol_prg.md)
- [Documentação GNUCobol](https://gnucobol.sourceforge.io/)
- [Open Mainframe Project](https://www.openmainframeproject.org/)

---

## Contato

Dúvidas, sugestões ou oportunidades:  
**Anderson Nascimento**  
anderson.nascimento.dev@gmail.com

---

Se desejar exemplos de uso, padrões de formatação ou tiver dúvidas sobre convenções, consulte os arquivos de exemplo ou entre em contato.
