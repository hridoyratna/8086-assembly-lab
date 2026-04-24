.MODEL SMALL
.STACK 100H
.DATA 
    msg1 db 13,10,'ENTER A HEX DIGIT: $ '
    msg2 db 13,10, 'IN DECIMAL IT IS $'
    msg3 db 13,10, 'DO YOU WANT TO DO IT AGAIN? $'
    msg4 db 13,10, 'LLEGAL CHARACTER _ ENTER 0 .. 9 OR A .. F: $' 
    msg5 db 13,10,'TIME OUT! $'

.CODE
MAIN: 
    MOV AX, @DATA
    MOV DS, AX
    
    JMP AGAIN 
    
AGAIN: 
    MOV CX, 0
     
    MOV AH, 09H
    LEA DX, msg1
    INT 21H
    
    MOV AH, 01H
    INT 21H
    MOV BL, AL
    
    JMP GO

    
INPUT: 

    MOV AH, 09H
    LEA DX, msg3
    INT 21H
    
    MOV AH, 01H
    INT 21H
    MOV CL, AL
    
    CMP CL, 'y'
    JE AGAIN
             
    CMP CL, 'Y'
    JE AGAIN
    
    JMP EXIT


GO:
    CMP BL, '9' 
    JA HEX 
    
    JB NUM
    
    JE NUM 
    
NUM:
    CMP BL, '0'
    
    JB ILLEGAL
    
    MOV AH, 09H
    LEA DX, msg2
    INT 21H
    
    MOV DL, BL
    MOV AH, 02H
    INT 21H
    
    JMP INPUT
       
    
HEX:
    CMP BL, 'F'
    JA ILLEGAL 
    
    MOV AH, 09H
    LEA DX, msg2
    INT 21H
    
    MOV DL, 49D
    MOV AH, 02H
    INT 21H
    
    SUB BL, 17D
    MOV DL, BL
    MOV AH, 02H
    INT 21H
    
    JMP INPUT
    
ILLEGAL: 
    INC CX
    CMP CX, 3
    JE TIME_OUT
    
    MOV AH, 09H
    LEA DX, msg4
    INT 21H 
    
    MOV AH, 01H
    INT 21H
    MOV BL, AL
    
    JMP GO
    
TIME_OUT:
    LEA DX, msg5
    MOV AH, 09H
    INT 21H
    
    JMP EXIT  
    
EXIT:
    MOV AH, 4CH
    INT 21H

END MAIN