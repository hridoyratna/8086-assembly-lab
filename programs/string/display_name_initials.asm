.MODEL SMALL 
.STACK 100H
.DATA
    str db 'ENTER THREE INITIALS: $ '
.CODE
MAIN:
     MOV AX, @DATA
     MOV DS, AX
     
     MOV AH, 09H
     LEA DX, str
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
     
     MOV AH, 02H
     MOV DL, 0DH
     INT 21H
     MOV DL, 0AH
     INT 21H
     
     MOV DL, BL
     MOV AH, 02H
     INT 21H  
     
     MOV AH, 02H
     MOV DL, 0DH
     INT 21H
     MOV DL, 0AH
     INT 21H
     
     MOV AH, 02H
     MOV DL, CL
     INT 21H
     
     MOV AH, 02H
     MOV DL, 0DH
     INT 21H
     MOV DL, 0AH
     INT 21H
     
     MOV AH, 02H
     MOV DL, BH
     INT 21H  
     
     MOV AH, 4CH
     INT 21H
     
     
     
 END MAIN