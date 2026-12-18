section .text
global reverse_i32
; Обмен концов массива до встречи индексов
reverse_i32:
    xor eax, eax
    test rdx, rdx
    jz .done
.loop:
    dec rdx                 ; правый индекс
    cmp rax, rdx
    jae .done
    mov r8d, [rcx+rax*4]
    mov r9d, [rcx+rdx*4]
    mov [rcx+rax*4], r9d
    mov [rcx+rdx*4], r8d
    inc rax                 ; левый индекс
    jmp .loop
.done:
    ret
