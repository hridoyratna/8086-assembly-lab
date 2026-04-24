.MODEL SMALL
.STACK 100H
.DATA
    msg1 db '***********$'
    msg2 db '****$'
.CODE
MAIN:

    MOV DL, '?'
    MOV AH, 02H
    INT 21H
    
    MOV AH, 01H
    INT 21H
    MOV BL, AL
    
    MOV AH, 01H
    INT 21H
    MOV CL, AL
    
    MOV AH, 01H
    INT 21H
    MOV BH, AL
    
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    MOV AH, 09H 
    LEA DX, msg1
    INT 21H
            
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    MOV AH, 09H 
    LEA DX, msg1
    INT 21H 
    
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    MOV AH, 09H 
    LEA DX, msg1
    INT 21H
    
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    MOV AH, 09H 
    LEA DX, msg1
    INT 21H
    
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    MOV AH, 09H 
    LEA DX, msg1
    INT 21H
    
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    MOV AH, 09H 
    LEA DX, msg2
    INT 21H
     
    MOV DL, BL
    MOV AH, 02H
    INT 21H
      
    MOV DL, CL
    MOV AH, 02H
    INT 21H
      
    MOV DL, BH  
    MOV AH, 02H
    INT 21H
    
    MOV AH, 09H 
    LEA DX, msg2
    INT 21H
    
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    MOV AH, 09H 
    LEA DX, msg1
    INT 21H
    
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    MOV AH, 09H 
    LEA DX, msg1
    INT 21H
    
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    MOV AH, 09H 
    LEA DX, msg1
    INT 21H
    
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    MOV AH, 09H 
    LEA DX, msg1
    INT 21H
    
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    MOV AH, 09H 
    LEA DX, msg1
    INT 21H
         
    
    MOV AH, 4CH
    INT 21H
END MAIN
    