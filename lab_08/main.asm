bits 64

global main

%define GTK_WIN_POS_CENTER 1
%define GTK_WINDOW_TOPLEVEL 0
%define GTK_ORIENTATION_VERTICAL 1
%define GTK_WIN_WIDTH 600
%define GTK_WIN_HEIGHT 380

extern gtk_init
extern gtk_main
extern gtk_window_new
extern gtk_widget_show_all
extern gtk_main_quit
extern g_signal_connect_data
extern gtk_window_set_title
extern gtk_window_set_default_size
extern gtk_window_set_position
extern gtk_box_new
extern gtk_container_add
extern gtk_box_pack_start
extern gtk_button_new_with_label
extern gtk_label_new
extern gtk_entry_new
extern gtk_entry_get_text
extern gtk_entry_set_text
extern gtk_editable_set_editable
extern strtoull
extern sprintf

section .bss
window:       resq 1
box:          resq 1
entry:        resq 1
binary_entry: resq 1
ones_entry:   resq 1
button:       resq 1
input_ptr:    resq 1
end_ptr:      resq 1
binary_str:   resb 80
ones_str:     resb 32

section .rodata
signal_destroy:  db "destroy", 0
signal_clicked:  db "clicked", 0
window_title:    db "Конвертер", 0
button_label:    db "Рассчитать", 0
prompt_text:     db "Введите число:", 0
binary_text:     db "Двоичное:", 0
ones_text:       db "Единиц:", 0
fmt_ones:        db "%d", 0
invalid_binary:  db "ошибка", 0
invalid_ones:    db "-", 0

section .text

_destroy_window:
    jmp gtk_main_quit

calculate_binary:
    push rbp
    mov rbp, rsp

    mov rdi, [rel entry]
    call gtk_entry_get_text
    mov [rel input_ptr], rax

    mov rsi, rax
    mov al, [rsi]
    test al, al
    jz .invalid
.validate_loop:
    mov al, [rsi]
    test al, al
    jz .parse
    cmp al, '0'
    jb .invalid
    cmp al, '9'
    ja .invalid
    inc rsi
    jmp .validate_loop

.parse:
    mov rdi, [rel input_ptr]
    lea rsi, [rel end_ptr]
    mov edx, 10
    call strtoull
    mov r8, rax

    mov rdx, [rel end_ptr]
    cmp rdx, [rel input_ptr]
    je .invalid
    mov al, [rdx]
    test al, al
    jne .invalid

    lea rdi, [rel binary_str]
    xor r9d, r9d
    xor r10d, r10d
    mov ecx, 63

.bit_loop:
    bt r8, rcx
    setc al
    test r9d, r9d
    jnz .store
    test al, al
    jz .next
    mov r9d, 1
.store:
    add al, '0'
    mov [rdi], al
    inc rdi
    cmp al, '1'
    jne .next
    inc r10d
.next:
    dec ecx
    jns .bit_loop

    test r9d, r9d
    jnz .done
    mov byte [rdi], '0'
    inc rdi
.done:
    mov byte [rdi], 0

    lea rdi, [rel ones_str]
    mov rsi, fmt_ones
    mov edx, r10d
    xor eax, eax
    call sprintf

    mov rdi, [rel binary_entry]
    lea rsi, [rel binary_str]
    call gtk_entry_set_text

    mov rdi, [rel ones_entry]
    lea rsi, [rel ones_str]
    call gtk_entry_set_text
    pop rbp
    ret

.invalid:
    mov rdi, [rel binary_entry]
    lea rsi, [rel invalid_binary]
    call gtk_entry_set_text

    mov rdi, [rel ones_entry]
    lea rsi, [rel invalid_ones]
    call gtk_entry_set_text
    pop rbp
    ret

main:
    push rbp
    mov rbp, rsp

    xor rdi, rdi
    xor rsi, rsi
    call gtk_init

    mov edi, GTK_WINDOW_TOPLEVEL
    call gtk_window_new
    mov [rel window], rax

    mov rdi, [rel window]
    mov rsi, window_title
    call gtk_window_set_title

    mov rdi, [rel window]
    mov esi, GTK_WIN_WIDTH
    mov edx, GTK_WIN_HEIGHT
    call gtk_window_set_default_size

    mov rdi, [rel window]
    mov esi, GTK_WIN_POS_CENTER
    call gtk_window_set_position

    mov rdi, [rel window]
    mov rsi, signal_destroy
    mov rdx, _destroy_window
    xor rcx, rcx
    xor r8, r8
    xor r9, r9
    call g_signal_connect_data

    mov edi, GTK_ORIENTATION_VERTICAL
    xor esi, esi
    call gtk_box_new
    mov [rel box], rax

    mov rdi, prompt_text
    call gtk_label_new
    mov rdi, [rel box]
    mov rsi, rax
    xor edx, edx
    xor ecx, ecx
    xor r8d, r8d
    call gtk_box_pack_start

    call gtk_entry_new
    mov [rel entry], rax
    mov rdi, [rel box]
    mov rsi, rax
    mov edx, 1
    mov ecx, 1
    xor r8d, r8d
    call gtk_box_pack_start

    mov rdi, binary_text
    call gtk_label_new
    mov rdi, [rel box]
    mov rsi, rax
    xor edx, edx
    xor ecx, ecx
    xor r8d, r8d
    call gtk_box_pack_start

    call gtk_entry_new
    mov [rel binary_entry], rax
    mov rdi, rax
    xor esi, esi
    call gtk_editable_set_editable
    mov rdi, [rel box]
    mov rsi, [rel binary_entry]
    mov edx, 1
    mov ecx, 1
    xor r8d, r8d
    call gtk_box_pack_start

    mov rdi, ones_text
    call gtk_label_new
    mov rdi, [rel box]
    mov rsi, rax
    xor edx, edx
    xor ecx, ecx
    xor r8d, r8d
    call gtk_box_pack_start

    call gtk_entry_new
    mov [rel ones_entry], rax
    mov rdi, rax
    xor esi, esi
    call gtk_editable_set_editable
    mov rdi, [rel box]
    mov rsi, [rel ones_entry]
    mov edx, 1
    mov ecx, 1
    xor r8d, r8d
    call gtk_box_pack_start

    mov rdi, button_label
    call gtk_button_new_with_label
    mov [rel button], rax
    mov rdi, [rel box]
    mov rsi, rax
    xor edx, edx
    xor ecx, ecx
    xor r8d, r8d
    call gtk_box_pack_start

    mov rdi, [rel button]
    mov rsi, signal_clicked
    mov rdx, calculate_binary
    xor rcx, rcx
    xor r8, r8
    xor r9, r9
    call g_signal_connect_data

    mov rdi, [rel window]
    mov rsi, [rel box]
    call gtk_container_add

    mov rdi, [rel window]
    call gtk_widget_show_all

    call gtk_main
    pop rbp
    ret