# COBOL - Formato do programa
Os programas COBOL devem ser escritos no formato de referência COBOL.

As seguintes áreas são descritas abaixo em termos de uma linha de 72 caracteres:

## Colunas 1 a 6: Área do Número de Sequência

A área do número de sequência pode ser usada para rotular uma linha de instrução de origem. O conteúdo desta área pode consistir em qualquer caractere do conjunto de caracteres do computador.

## Coluna 7: Área Indicadora (comentários e continuação)

- Qualquer frase, entrada, cláusula ou frase que exija mais de uma linha pode ser continuada na Área B da próxima linha que não seja uma
    - Comment line
    - Blank line

- A área A de uma linha de continuação deve estar em branco.

- Se não houver hífen (-) na área do indicador.

- Presume-se que o último caractere da linha anterior seja seguido por um espaço.

- Se o hífen estiver na Área do Indicador: O primeiro caractere não em branco desta linha de continuação segue imediatamente o último caractere não em branco da linha de continuação.

- Se a linha continuada contiver um literal não numérico sem aspas de fechamento:
    - Todos os espaços no final da linha contínua (através da coluna 72) fazem parte do litral.
    - A linha de continuação deve conter um hífen na área do indicador.
    - O primeiro caractere não em branco deve ser aspas e Literal.
    - Continua com o caractere após as aspas.

## Colunas 8 a 11: Área A: 

Os seguintes itens devem começar na Área A:
- Division header
- Section header
- Paragraph header or paragraph name
- Level indicator or level-number (01 77)
- DECLARATIVES and END DECLARATIVES.
- End program header.

## Colunas 12 a 72: Área B: 
- Entries, sentences, statements, clauses
- Continuation lines.

## Colunas 73 a 80: Identificação do programa: 
- This area was originally designed for entering the program identification on each individual line of code
- Once cards were replaced with disk drives, this area fell into disuse.

## Comentários

Um comentário é uma cadeia de caracteres que pode conter qualquer combinação de caracteres do conjunto de caracteres do computador. Não afeta a execução do programa. É ignorado pelo compilador.

Uma linha de comentário é qualquer linha com um asterisco (*) ou barra (/) na área do indicador (coluna 7) da linha. O comentário pode ser escrito em qualquer lugar na Área A e na Área B dessa linha e pode consistir em qualquer combinação de caracteres do conjunto de caracteres do computador.

As linhas de comentário podem ser colocadas em qualquer lugar em um programa, método ou definição de classe. As linhas de comentários colocadas antes do cabeçalho da divisão de identificação devem seguir quaisquer cartões de controle (por exemplo, PROCESS ou CBL).

Importante: Várias linhas de comentários são permitidas. Cada um deve começar com um asterisco (*) ou uma barra (/) na área do indicador (coluna 7).