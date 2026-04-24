.MODEL SMALL
.STACK 100H
.DATA
    str db 'Hridoy is a student of JSTU$'
.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX  
    
    MOV AH, 09H
    LEA DX, str
    INT 21H
    
    MOV AH, 4CH
    INT 21H
END MAIN