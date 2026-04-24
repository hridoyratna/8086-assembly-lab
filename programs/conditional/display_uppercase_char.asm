.MODEL SMALL
.STACK 100H
.DATA  
    MSG DB 'ENTER A CHAR: $'
.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH, 09H
    LEA DX, MSG
    INT 21H
    
    MOV AH, 01H
    INT 21H 
    
    CMP AL, 'A'
    JB  EXIT
    
    CMP AL, 'Z'
    JA  EXIT  
    
    MOV DL, AL      
    MOV AH, 02H
    INT 21H 
    
EXIT:
    MOV AH, 4CH
    INT 21H

END MAIN