.MODEL SMALL
.STACK 100H
.DATA
    msg db 'First character: $'
.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, 'H'
    MOV BL, 'B'

    CMP AL, BL
    JBE STORE_AL

    MOV CL, BL
    JMP DISPLAY

STORE_AL:
    MOV CL, AL

DISPLAY:
    MOV AH, 09H
    LEA DX, msg
    INT 21H

    MOV DL, CL
    MOV AH, 02H
    INT 21H

    MOV AH, 4CH
    INT 21H

END MAIN