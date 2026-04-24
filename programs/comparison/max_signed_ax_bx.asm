.MODEL SMALL
.STACK 100H

.DATA
    msg db 'Max number : $'
.CODE
MAIN::
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AX, 3
    MOV BX, 9
    
    MOV CX, AX
    CMP AX, BX
    JGE DONE
    MOV CX, BX
    
DONE:
    MOV AH, 09H
    LEA DX, msg
    INT 21H
    
    ADD CX, 48D
    MOV DL, CL
    MOV AH, 02H
    INT 21H
    
    
    MOV AH, 4CH
    INT 21H
END MAIN
    
    