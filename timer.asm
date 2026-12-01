%ifndef TIMER_H
%define TIMER_H

; round control: timer interrupt, the main loop of the round and the end of the round.
; The drawing routines it calls (draw_pot, erase_pot, draw_time) are in run.asm.

timer_isr:
    push es
    push ax
    push ds
    push cs
    pop ds
    inc word [count]
    cmp word [count], ROUND_TICKS
    jne continue_timer
    ; round time is up
    ; Restore original timer interrupt vector
    xor ax, ax
    mov es, ax

    mov ax, [old_timer]
    mov [es:8*4], ax
    mov ax, [old_seg]
    mov [es:8*4+2], ax
    pop ds
    pop ax
    pop es
    jmp collide_object

continue_timer:
    ; Send EOI to PIC
    mov al, 20h
    out 20h, al
    pop ds
    pop ax
    pop es
    iret
;----hook complete bro

hook:
;timer hooking 
    push es
    mov word [count], 0
    mov word [time_shown], TIME_START
    xor ax, ax
    mov es, ax
    mov ax, [es:8*4]
    mov [old_timer], ax
    mov ax, [es:8*4+2]
    mov [old_seg], ax
    ; Install our ISR
    cli
    mov word [es:8*4], timer_isr
    mov ax, cs
    mov [es:8*4+2], ax
    sti

; ---- keep reading the keyboard until the timer ends the round ----
pot_loop:
    call check_key
    call update_time
    call update_objects
    jmp pot_loop

collide_object:
pop es
mov ax,[score]
mov [bp+4],ax               ; hand the score back to the caller (end screen)
mov al,20h
out 20h,al
sti
mov sp,bp
pop bp
   ret

; ---- end_game: bomb or tnt was caught - finish the round right now ----
end_game:
    cli
    xor ax, ax
    mov es, ax
    mov ax, [old_timer]     ; give the timer interrupt back
    mov [es:8*4], ax
    mov ax, [old_seg]
    mov [es:8*4+2], ax
    mov ax, [score]
    mov [bp+4], ax          ; hand the score back to the caller (end screen)
    mov ax, 0B800h
    mov es, ax
    sti
    mov sp, bp              ; throw away everything pushed during the round
    pop bp
    ret

; ---- data ----
count dw 0
old_timer: dw 0
old_seg : dw 0

%endif
