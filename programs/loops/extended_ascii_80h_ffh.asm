.MODEL SMALL
.STACK 100H
.CODE
MAIN:
    MOV CX, 80H      ; start from 80H
    MOV BL, 0        ; counter for 10 chars

PRINT:
    CMP CX, 100H       ; stop after FFH (255)
    JE EXIT

    MOV DL, CL       ; ? correct register
    MOV AH, 02H
    INT 21H

    ; print space
    MOV DL, ' '
    INT 21H

    INC BL
    CMP BL, 10
    JE NEWLINE

    INC CX
    JMP PRINT

NEWLINE:
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H

    MOV BL, 0
    INC CX
    JMP PRINT

EXIT:
    MOV AH, 4CH
    INT 21H
END MAIN