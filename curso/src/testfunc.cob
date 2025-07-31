       IDENTIFICATION DIVISION.
       PROGRAM-ID. TESTFUNC.
       AUTHOR. ANDERSON ABREU.
       DATE-WRITTEN. 16/03/2022.
       DATE-COMPILED.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       FILE SECTION.

       WORKING-STORAGE SECTION.
       01  WS-COMPILED-DT.
           05  WS-COMP-YYYY    PIC X(4).
           05  WS-COMP-MM      PIC X(2).
           05  WS-COMP-DD      PIC X(2).
           05  WS-COMP-HH      PIC X(2).
           05  WS-COMP-MIN     PIC X(2).
           05  WS-COMP-SS      PIC X(2).
       01  WS-EXEC-DT.
           05  WS-EXEC-YYYY    PIC X(4).
           05  WS-EXEC-MM      PIC X(2).
           05  WS-EXEC-DD      PIC X(2).
           05  WS-EXEC-HH      PIC X(2).
           05  WS-EXEC-MIN     PIC X(2).
           05  WS-EXEC-SS      PIC X(2).

       PROCEDURE DIVISION.
      * Exibe mensagem inicial
        DISPLAY "TESTFUNC Start - GnuCOBOL".
      * Captura data/hora de compilacao e execucao
        MOVE FUNCTION WHEN-COMPILED         TO WS-COMPILED-DT
        MOVE FUNCTION CURRENT-DATE          TO WS-EXEC-DT
      * Exibe data/hora de compilacao
        DISPLAY "Compilado: "
               WS-COMP-DD "/" WS-COMP-MM "/" WS-COMP-YYYY
        DISPLAY "Hora compilacao: "
               WS-COMP-HH ":" WS-COMP-MIN ":" WS-COMP-SS
      * Exibe data/hora de execucao
        DISPLAY "Executado: "
               WS-EXEC-DD "/" WS-EXEC-MM "/" WS-EXEC-YYYY
        DISPLAY "Hora execucao: "
               WS-EXEC-HH ":" WS-EXEC-MIN ":" WS-EXEC-SS
        DISPLAY "TESTFUNC Finalizado com sucesso."
        STOP RUN.
       END PROGRAM TESTFUNC.
