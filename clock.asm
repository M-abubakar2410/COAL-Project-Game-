%ifndef CLOCK_H
%define CLOCK_H

; clock: seconds left worked out from the timer ticks.
; The drawing routine it calls (draw_time) is in run.asm.

; ---- update_time: work out the seconds left from the timer ticks ----
; the timer ISR adds 1 to [count] about 18.2 times a second, so
; seconds passed = count * 10 / 182.  The clock is redrawn only when
; the number of seconds left has changed.
update_time:
    push ax
    push bx
    push dx
    mov ax, [count]
    mov bx, 10
    mul bx                  ; DX:AX = count * 10
    mov bx, 182
    div bx                  ; AX = whole seconds since the round started
    mov bx, TIME_START
    sub bx, ax              ; BX = seconds left
    jae ut_left_ok
    xor bx, bx              ; never go below 0:00
ut_left_ok:
    cmp bx, [time_shown]
    je ut_done              ; same second as before, nothing to redraw
    mov [time_shown], bx
    mov ax, bx
    call draw_time
ut_done:
    pop dx
    pop bx
    pop ax
    ret

; ---- data ----
time_shown dw TIME_START    ; seconds left that are on screen right now

%endif
