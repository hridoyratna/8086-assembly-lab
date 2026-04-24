.MODEL SMALL
.STACK 100H
.DATA  
    MSG DB 'INPUT OKAY$'
.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX
    

    MOV AH, 01H
    INT 21H    
    
    CMP AL, 'y'
    JE  DISPLAY
    
    CMP AL, 'Y'
    JE  DISPLAY
    
    JMP EXIT
    
DISPLAY:
    MOV AH, 09H
    LEA DX, MSG
    INT 21H
    
    MOV DL, 0DH
    MOV AH, 02H
    INT 21H
    MOV DL, 0AH
    MOV AH, 02H
    INT 21H    
    
EXIT:
    MOV AH, 4CH
    INT 21H

END MAIN