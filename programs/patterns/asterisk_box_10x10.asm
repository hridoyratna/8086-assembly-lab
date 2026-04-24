.MODEL SMALL
.STACK 100H
.DATA
    star db '*'
    newline db 13,10,'$'

.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX

    MOV CX, 10        

ROW_LOOP:
    PUSH CX           
    MOV CX, 10        

COL_LOOP:
    MOV DL, '*'
    MOV AH, 02H
    INT 21H
    LOOP COL_LOOP

    MOV AH, 09H
    LEA DX, newline
    INT 21H

    POP CX            
    LOOP ROW_LOOP

    MOV AH, 4CH
    INT 21H

END MAIN