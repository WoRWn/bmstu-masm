PUBLIC process_matrix
EXTRN matrix:BYTE
EXTRN n_rows:BYTE
EXTRN m_cols:BYTE

CODE SEGMENT
    ASSUME CS:CODE
process_matrix PROC FAR
    mov ax, SEG matrix
    mov ds, ax

    mov cl, n_rows
    xor ch, ch
    test cx, cx 
    jz end_proc
    xor bx, bx  

row_loop:
    push cx
    mov cl, m_cols
    xor ch, ch
    test cx, cx
    jz skip_row
    xor si, si

col_loop:
    mov ax, bx
    mov di, 9
    mul di
    add ax, si
    mov di, ax

    mov al, matrix[di]

    cmp al, 'A'
    jb skip_convert
    cmp al, 'Z'
    ja skip_convert

    test al, 1  
    jnz skip_convert 

    add al, 32
    mov matrix[di], al

skip_convert:
    inc si
    loop col_loop

skip_row:
    inc bx
    pop cx
    loop row_loop

end_proc:
    ret
process_matrix ENDP
CODE ENDS
END