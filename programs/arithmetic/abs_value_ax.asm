.MODEL SMALL
.STACK 100H
.DATA
    msg db 'Result: $'
.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AX, -6
    
    CMP AX, 0
    JGE DONE
    NEG AX
DONE:
    MOV AH, 09H
    LEA DX, msg
    INT 21H
    
    MOV AH, 0
    MOV BL, 10
    DIV BL
    
    MOV DL, AH
    ADD DL, 48D
    MOV AH, 02H 
    INT 21H
    
    MOV AH, 4CH
    INT 21H
    
END MAIN
    