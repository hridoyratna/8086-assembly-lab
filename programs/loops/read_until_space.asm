.MODEL SMALL
.STACK 100H
.DATA
    MSG DB 'Enter characters <stop at space>: $'
.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH, 09H
    LEA DX, MSG
    INT 21H  
    
READ_LOOP:
    MOV AH, 01H
    INT 21H    
    
    CMP AL, ' '
    JE INPUT 
    
    MOV DL, AL
    MOV AH, 02H
    INT 21H
    
    JMP READ_LOOP
    
INPUT:
    MOV DL, 13
    MOV AH, 02H
    INT 21H
    
    MOV DL, 10
    INT 21H
    
    MOV AH, 4CH
    INT 21H
    
    
END MAIN