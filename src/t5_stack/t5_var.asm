section .text
global hash_v
; FNV-1a, расчёт по модулю 2^32
hash_v:
    mov eax, 2166136261
    test rdx, rdx
    jz .done
.loop:
    movzx r8d, byte [rcx]   ; очередной байт без знака
    xor eax, r8d
    imul eax, eax, 16777619
    inc rcx
    dec rdx
    jnz .loop
.done:
    ret
