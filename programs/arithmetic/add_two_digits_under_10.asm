.MODEL SMALL
.STACK 100H
.DATA
    msg1 db 13,10,'THE SUM OF $'
    msg2 db ' AND $'
    msg3 db ' IS $'
    
.CODE
MAIN:  
    MOV DL, '?'
    MOV AH, 02H
    INT 21H
    
    MOV AH, 01H
    INT 21H
    MOV BL,AL
    
    MOV AH, 01H
    INT 21H
    MOV CL, AL 
    

    
    MOV AX, @DATA
    MOV DS, AX   
    
    MOV AH, 09H
    LEA DX, msg1
    INT 21H
    
    MOV AH, 02H
    MOV DL, BL
    INT 21H
    
    MOV AH, 09H
    LEA DX, msg2
    INT 21H
    
    MOV AH, 02H
    MOV DL, CL
    INT 21H
    
    MOV AH, 09H
    LEA DX, msg3
    INT 21H
    
    ADD BL,CL
    SUB BL,48D
    
    MOV DL, BL
    MOV AH, 02H
    INT 21H
            
    MOV AH, 4CH
    INT 21H
    
    

END MAIN
    
    