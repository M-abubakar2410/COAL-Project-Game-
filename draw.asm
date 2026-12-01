%ifndef DRAW_H
%define DRAW_H

; ---- draw: SI -> table of  colour, (offset,width,height) rectangles, 0 ... ; a colour of 0 ends the table
draw:
    push bx
    push dx
d_colour:
    lodsw                   ; AX = cell (colour + space)
    or ax, ax
    jz d_done
d_rect:
    mov di, [si]            ; offset, 0 = next colour
    add si, 2
    or di, di
    jz d_colour
    mov bx, [si]            ; width
    mov dx, [si+2]          ; height
    add si, 4
d_row:
    mov cx, bx
    push di
    rep stosw
    pop di
    add di, 160             ; next row
    dec dx
    jnz d_row
    jmp d_rect
d_done:
    pop dx
    pop bx
    ret

; ---- text: SI -> records of  dw offset / db colour,'chars',0 ; an offset of 0 ends the table
text:
    mov di, [si]
    add si, 2
    or di, di
    jz t_done
    mov ah, [si]
    inc si
t_char:
    lodsb
    or al, al
    jz text
    stosw
    jmp t_char
t_done:
    ret
%endif
