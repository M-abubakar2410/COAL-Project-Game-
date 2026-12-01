%ifndef RANDOM_H
%define RANDOM_H

; random number generator used by the falling objects

; ---- random: CX = range, returns AX = a random number 0 .. CX-1 ----
random:
    push dx
    mov ax, [seed]
    mov dx, 25173   ; this is a constant value of generating the random number 
    mul dx                  ; linear congruential generator
    add ax, 13849  ; this is also a constant value
    mov [seed], ax
    shr ax, 4               ; the low bits are the least random, drop them
    xor dx, dx
    div cx
    mov ax, dx
    pop dx
    ret

; ---- data ----
seed dw 1                   ; random number generator state

%endif
