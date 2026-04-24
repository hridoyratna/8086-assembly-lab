.MODEL SMALL
.STACK 100H
.DATA 
    char1 db 'Enter a small hand character: $'
    char2 db 13,10,'Given small letter into capital letter: $'
.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH, 09H
    LEA DX, char1
    INT 21H 
    
    MOV AH, 01H
    INT 21H
    MOV BL, AL 
     
    
    CMP BL, 'a'
    JB SKIP
    CMP BL, 'z'
    JA SKIP
    
    SUB BL, 20H
    
SKIP:
    MOV AH, 09H
    LEA DX, char2
    INT 21H
    
    MOV DL, BL
    MOV AH, 02H
    INT 21H
    
    MOV AH, 4CH
    INT 21H
    
END MAIN