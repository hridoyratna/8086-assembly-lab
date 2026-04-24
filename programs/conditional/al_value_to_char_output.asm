.MODEL SMALL
.STACK 100H
.DATA
.CODE
MAIN:
    MOV AH, 01H
    ADD AL, 48D
    INT 21H
    
    CMP AL, '1'
    JE  SHOW_O 
    
    CMP AL, '3'
    JE  SHOW_O 
    
    CMP AL, '2'
    JE  SHOW_E 
    
    CMP AL, '4'
    JE  SHOW_E
    
    JMP DONE
SHOW_O:
    MOV DL, 'o'
    JMP PRINT
    
SHOW_E:
    MOV DL, 'e' 
    
PRINT:
    MOV AH, 02H
    INT 21H
    
DONE:
    MOV AH, 4CH
    INT 21H

END MAIN