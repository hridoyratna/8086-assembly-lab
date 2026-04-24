.MODEL SMALL
.STACK 100H
.DATA
    msg1 db 'Enter a number: $'
    msg2 db 13,10,'Entered number is: $'
    
.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH, 09H
    LEA DX, msg1
    INT 21H
    
    MOV AH, 01H
    INT 21H
    MOV BL, AL
    
    MOV AH, 09H
    LEA DX, msg2
    INT 21H
    
    MOV DL, BL
    MOV AH, 02H
    INT 21H
    
    MOV AH, 4CH
    INT 21H
END MAIN
