.MODEL SMALL
.STACK 100H
.DATA
    msg1 db 13,10,'ENTER TWO CAPITAL LETTERS: $'
    msg2 db 13,10,'IN ALPHABETIC ORDER OF THIS TWO CAPITAL LETTERS: $'
.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX
    
    MOV DL, '?'
    MOV AH, 02H
    INT 21H
    
    MOV AH, 09H
    LEA DX, msg1
    INT 21H 
    
    MOV AH, 01H
    INT 21H 
    MOV BL, AL
    
    MOV AH, 01H
    INT 21H
    MOV CL, AL
    
    MOV AH, 09H
    LEA DX, msg2
    INT 21H
    
    CMP BL, CL
    JA GO
    
    MOV DL, BL
    MOV AH, 02H
    INT 21H
    
    MOV DL, ' '
    MOV AH, 02H
    INT 21H
    
    MOV DL, CL
    MOV AH, 02H
    INT 21H 
    
    JMP EXIT
GO:
    MOV DL, CL
    MOV AH, 02H
    INT 21H 
    
    MOV DL, ' '
    MOV AH, 02H
    INT 21H
    
    MOV DL, BL
    MOV AH, 02H
    INT 21H
    
    JMP EXIT
    
EXIT:    
    MOV AH, 4CH
    INT 21H
    
END MAIN    
    
    