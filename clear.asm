%ifndef CLEAR_H ;if !def
%define CLEAR_H

clrscr:
    push ax
    push di

    mov ax, 0B800h
    mov es, ax
    xor di, di

    mov ax, 0720h
    mov cx, 4000
    rep stosw

    pop di
    pop ax
    ret

%endif