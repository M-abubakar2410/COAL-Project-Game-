%ifndef KEYBOARD_H
%define KEYBOARD_H

; keyboard: read the arrow keys without waiting

; ---- check_key: look at the keyboard without waiting ----
; left arrow -> move_left, right arrow -> move_right, other keys are ignored
check_key:
    push ax
    mov ah, 01h ;in order to check if there is any key waiting in the buffer
    int 16h                 ; ZF = 1 -> no key waiting
    jz ck_done
    mov ah, 00h  ;in order to read what is at buffer
    int 16h                 ; AH = scan code of the key
    cmp ah, 4Bh             ; left arrow
    jne ck_right
    call move_left
    jmp ck_done
ck_right:
    cmp ah, 4Dh             ; right arrow
    jne ck_done
    call move_right
ck_done:
    pop ax
    ret

%endif
