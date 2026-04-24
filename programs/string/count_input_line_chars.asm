.MODEL SMALL
.STACK 100H
.DATA  
    MSG DB 'Enter a line: $' 
    COUNTER_MSG DB 13,10, 'NUMER OF CHARACTER: $'
    BUFFER DB 100,0
.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH, 09H
    LEA DX, MSG
    INT 21H
    
    LEA DX, BUFFER 
    MOV AH, 0AH
    INT 21H
    
    MOV AH, 09H
    LEA DX, COUNTER_MSG
    INT 21H
    
    MOV AL, BUFFER + 1
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 02H
    INT 21H
    
    MOV DL, 13
    INT 21H
    MOV DL, 10
    INT 21H
    
    MOV AH, 4CH
    INT 21H

END MAIN