CODE SEGMENT PARA PUBLIC 'CODE'
ASSUME CS:CODE, DS:CODE, SS:CODE
JMP INIT

OLD_VEC dd ?
TICK_CNT db 0
RATE_Idx db 31

MULTI_ISR proc FAR
    cmp ax, 0C000h     
    jne PASS_OLD_2F
    mov al, 0FFh     
    iret
PASS_OLD_2F:
    jmp dword ptr CS:OLD_VEC_2F 
MULTI_ISR ENDP
OLD_VEC_2F dd ?      

TIMER_ISR proc FAR
    push ax
    push bx
    push cx
    push dx
    
    inc CS:TICK_CNT 
    cmp CS:TICK_CNT, 18
    jb SKIP_RATE_CHANGE  
    
    mov CS:TICK_CNT, 0
    
    dec CS:RATE_Idx
    cmp CS:RATE_Idx, 0
    jge DO_PORT_WRITE
    mov CS:RATE_Idx, 31
DO_PORT_WRITE:
    mov dx, 60h 
    mov al, 0F3h 
    out dx, al
    
    mov cx, 2000
WAIT_ACK_LOOP:
    in al, dx
    cmp al, 0FAh
    je SEND_RATE_BYTE
    loop WAIT_ACK_LOOP
    jmp SKIP_RATE_CHANGE 
SEND_RATE_BYTE:
    mov al, CS:RATE_Idx
    out dx, al
SKIP_RATE_CHANGE:
    pop dx
    pop cx
    pop bx
    pop ax
    jmp dword ptr CS:OLD_VEC
TIMER_ISR ENDP
RESIDENT_END label byte

INIT:
    push cs
    pop ds
    
    mov ax, 0C000h
    int 2Fh
    cmp al, 0FFh
    je EXIT_ALREADY_LOADED
    
    mov ah, 35h
    mov al, 1Ch
    int 21h
    mov word ptr OLD_VEC, bx
    mov word ptr OLD_VEC+2, es
    
    mov ah, 35h
    mov al, 2Fh
    int 21h
    mov word ptr OLD_VEC_2F, bx
    mov word ptr OLD_VEC_2F+2, es
    
    mov ah, 25h
    mov al, 1Ch
    mov dx, OFFSET TIMER_ISR
    INT 21H
    
    mov ah, 25h
    mov al, 2Fh
    mov dx, OFFSET MULTI_ISR
    INT 21H
    
    mov dx, OFFSET RESIDENT_END
    ADD dx, 15          
    SHR dx, 1           
    SHR dx, 1           
    SHR dx, 1           
    SHR dx, 1           
    
    ADD dx, 10h
    
    mov al, 0
    mov ah, 31h
    INT 21h
EXIT_ALREADY_LOADED:
    mov ax, 4C00h
    INT 21h
CODE ENDS
END INIT