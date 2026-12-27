PUBLIC matrix
PUBLIC n_rows
PUBLIC m_cols
EXTRN process_matrix:FAR

DATA SEGMENT
    matrix  DB 81 DUP(' ')
    n_rows  DB 0
    m_cols  DB 0
    msg_n   DB 'Enter rows N (1-9): $'
    msg_m   DB 13, 10, 'Enter cols M (1-9): $'
    msg_in  DB 13, 10, 'Enter elements:', 13, 10, '$'
    msg_out DB 13, 10, 'Result:', 13, 10, '$'
    newline DB 13, 10, '$'
DATA ENDS

STACK SEGMENT STACK 'STACK'
    DW 100h DUP(0)
STACK ENDS

CODE SEGMENT
    ASSUME CS:CODE, DS:DATA, SS:STACK
start:
    mov ax, DATA
    mov ds, ax

    mov ah, 09h
    lea dx, msg_n
    int 21h
    mov ah, 01h
    int 21h
    sub al, '0'       
    mov n_rows, al

    mov ah, 09h
    lea dx, msg_m
    int 21h
    mov ah, 01h
    int 21h
    sub al, '0'
    mov m_cols, al

    mov ah, 09h
    lea dx, msg_in
    int 21h

    mov cl, n_rows    
    xor ch, ch
    xor bx, bx

input_row:
    push cx
    mov cl, m_cols    
    xor ch, ch
    xor si, si 

input_col:
    mov ah, 01h       
    int 21h
    
    push ax 
    
    mov ax, bx
    mov di, 9
    mul di
    add ax, si
    mov di, ax
    
    pop ax 
    mov matrix[di], al 

    inc si
    loop input_col

    mov ah, 09h
    lea dx, newline
    int 21h

    inc bx
    pop cx
    loop input_row

    call process_matrix

    mov ah, 09h
    lea dx, msg_out
    int 21h

    mov cl, n_rows
    xor ch, ch
    xor bx, bx

print_row:
    push cx
    mov cl, m_cols
    xor ch, ch
    xor si, si

print_col:
    mov ax, bx
    mov di, 9
    mul di
    add ax, si
    mov di, ax

    mov dl, matrix[di]
    mov ah, 02h       
    int 21h

    mov dl, ' ' 
    mov ah, 02h
    int 21h

    inc si
    loop print_col

    mov ah, 09h
    lea dx, newline
    int 21h

    inc bx
    pop cx
    loop print_row

    mov ah, 4Ch
    int 21h
CODE ENDS
END start