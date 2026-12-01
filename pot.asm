%ifndef POT_H
%define POT_H

; pot movement: one step left / right, kept between POT_MIN and POT_MAX.
; The pot is 12 columns wide and sits on screen rows 37-42.
; [pot_col] = column of its left edge (POT_MIN .. POT_MAX).
; Every subroutine here leaves the registers as it found them.
; The drawing routines it calls (draw_pot, erase_pot) are in run.asm.

; ---- move_left / move_right: one step in that direction ----
move_left:
    push ax
    mov ax, [pot_col]
    sub ax, POT_STEP
    call move_pot
    pop ax
    ret

move_right:
    push ax
    mov ax, [pot_col]
    add ax, POT_STEP
    call move_pot
    pop ax
    ret

; ---- move_pot: AX = requested column ----
; keeps it between POT_MIN and POT_MAX, then erases the pot, stores the
; new column and draws the pot again (nothing is redrawn at a wall)
move_pot:
    cmp ax, POT_MIN ;comparing with the minimum val
    jge mp_low_ok
    mov ax, POT_MIN ; if ax<min val then ax =min val 
mp_low_ok:
    cmp ax, POT_MAX ;comparing with max val
    jle mp_high_ok
    mov ax, POT_MAX ;if ax > max then ax= max val
mp_high_ok:
    cmp ax, [pot_col]
    je mp_done
    call erase_pot
    mov [pot_col], ax
    call draw_pot
mp_done:
    ret

; ---- data ----
pot_col dw POT_START

%endif
