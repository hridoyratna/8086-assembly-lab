.MODEL SMALL
.STACK 100H

.DATA
    msg1 db 13,10,'ENTER A STRING OF CAPITAL LETTERS: $'
    msg2 db 13,10,'THE LONGEST CONSECUTIVELY INCREASING STRING IS: $'

    input  db 100 DUP('$')
    longest db 100 DUP('$')
    current db 100 DUP('$')

.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX

    LEA DX, msg1
    MOV AH, 09H
    INT 21H
    
    LEA SI, input
READ:
    MOV AH, 01H
    INT 21H
    CMP AL, 13
    JE PROCESS
    MOV [SI], AL
    INC SI
    JMP READ

PROCESS:
    LEA SI, input
    LEA DI, current
    LEA BX, longest

    XOR CX, CX        
    XOR DX, DX        

    MOV AL, [SI]
    MOV [DI], AL
    INC SI
    INC DI
    MOV CX, 1

NEXT_CHAR:
    MOV AL, [SI]
    CMP AL, 0
    JE FINISH

    MOV AH, [SI-1]

    MOV BL, AH
    INC BL
    CMP AL, BL
    JNE BREAK_SEQ

    MOV [DI], AL
    INC DI
    INC CX
    INC SI
    JMP NEXT_CHAR

BREAK_SEQ:
    CMP CX, DX
    JLE RESET

    PUSH SI
    PUSH DI
    PUSH CX

    LEA SI, current
    LEA DI, longest
    MOV BX, CX

COPY:
    MOV AL, [SI]
    MOV [DI], AL
    INC SI
    INC DI
    DEC BX
    JNZ COPY

    MOV DX, CX

    POP CX
    POP DI
    POP SI

RESET:
    LEA DI, current
    MOV AL, [SI]
    MOV [DI], AL
    INC DI
    MOV CX, 1
    INC SI
    JMP NEXT_CHAR

FINISH:
    CMP CX, DX
    JLE PRINT

    LEA SI, current
    LEA DI, longest
    MOV BX, CX

FINAL_COPY:
    MOV AL, [SI]
    MOV [DI], AL
    INC SI
    INC DI
    DEC BX
    JNZ FINAL_COPY

PRINT:
    LEA DX, msg2
    MOV AH, 09H
    INT 21H

    LEA SI, longest

PRINT_LOOP:
    MOV DL, [SI]
    CMP DL, '$'
    JE EXIT
    MOV AH, 02H
    INT 21H
    INC SI
    JMP PRINT_LOOP

EXIT:
    MOV AH, 4CH
    INT 21H

END MAIN