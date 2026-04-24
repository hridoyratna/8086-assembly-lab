.MODEL SMALL
.STACK 100H
.DATA
    str1 db 'ENTER A HEX DIGIT(A-F): $' 
    str2 db 13, 10, 'IN DECIMAL IT IS: $'
.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH, 09H
    LEA DX, str1 
    INT 21H
    
    
    MOV AH, 01H
    INT 21H
    MOV BL, AL
    
    SUB BL, 17D
    
    MOV AH, 09H
    LEA DX, str2
    INT 21H
    
    MOV DL,49D
    MOV AH, 02H
    INT 21H 
    
    MOV DL, BL 
    MOV AH,02H
    INT 21H
    
    
    MOV AH, 4CH
    INT 21H
END MAIN