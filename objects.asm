%ifndef OBJECTS_H
%define OBJECTS_H

; falling objects (the drawing routines are in run.asm)
; Five objects (apple, banana, mango, bomb, tnt) fall one row at a time.
; Every object waits a random time, appears at a random column and falls at
; its own random speed.  When it reaches the pot's rim it is either caught
; (the pot overlaps it) or missed.  Objects are redrawn once per timer tick.
;   apple  caught -> +10      banana caught -> +5      mango caught -> +15
;   bomb or tnt caught -> the round ends at once
; BX is always "object number * 2" (the tables below are word tables).

; ---- init_objects: called once per round, after the screen is drawn ----
init_objects:
    push ax
    push bx
    push cx
    push dx
    mov ah, 0 ;this is a service of getting the current tick count from bios clock
    int 1Ah                 ; CX:DX = BIOS clock ticks -> random seed
    mov [seed], dx
    mov word [score], 0
    mov word [last_tick], 0
    xor bx, bx
io_loop:
    mov word [obj_row+bx], -1   ; not on screen yet
    call set_delay              ; wait a random time before the first drop
    add bx, 2
    cmp bx, NUM_OBJ*2
    jb io_loop
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; ---- set_delay: object BX waits a random number of ticks before it falls ----
set_delay:
    push ax
    push cx
    mov cx, [obj_maxdelay+bx]
    call random ;in this subroutine we are gonna find a limmit of 0 to maxdelay -1 inorder to generate a random number. the random number will be in this range
    inc ax                  ; at least 1 tick
    mov [obj_delay+bx], ax
    pop cx
    pop ax
    ret

; ---- spawn_object: put object BX at the top, random column and speed ----
spawn_object:
    push ax
    push cx
    mov cx, 81
    sub cx, [obj_width+bx]  ; left edge may be 0 .. 80-width
    call random
    mov [obj_col+bx], ax
    mov word [obj_row+bx], START_ROW
    mov cx, 3
    call random
    add ax, 2               ; 2..4 ticks per row
    mov [obj_speed+bx], ax
    mov word [obj_timer+bx], 0
    pop cx
    pop ax
    ret

; ---- land_object: object BX reached the pot's rim ----
land_object:
    push ax
    push cx
    mov ax, [obj_col+bx]
    mov cx, [pot_col]
    add cx, POT_WIDTH-1     ; right edge of the pot
    cmp ax, cx
    ja lo_done              ; object is right of the pot -> missed
    add ax, [obj_width+bx]
    dec ax                  ; right edge of the object
    cmp ax, [pot_col]
    jb lo_done              ; object is left of the pot -> missed
    ; caught
    mov ax, [obj_points+bx]
    test ax, ax
    jnz lo_fruit
    jmp end_game            ; points = 0 means bomb or tnt
lo_fruit:
    add [score], ax
    mov ax, [score]
    call draw_score
lo_done:
    mov word [obj_row+bx], -1   ; gone; it comes back after a random wait
    call set_delay
    pop cx
    pop ax
    ret

; ---- update_objects: once per timer tick move every object down one step ----
update_objects:
    push ax
    mov ax, [count]
    cmp ax, [last_tick]
    je uo_exit              ; no new tick yet
    mov [last_tick], ax
    push bx
    call erase_objects      ; take the old pictures off the screen
    xor bx, bx
uo_next:
    cmp word [obj_row+bx], -1
    jne uo_falling
    dec word [obj_delay+bx] ; waiting to appear
    jnz uo_advance
    call spawn_object
    jmp uo_advance
uo_falling:
    inc word [obj_timer+bx]
    mov ax, [obj_timer+bx]
    cmp ax, [obj_speed+bx]
    jb uo_advance           ; not time to move yet
    mov word [obj_timer+bx], 0
    inc word [obj_row+bx]
    mov ax, [obj_row+bx]
    add ax, [obj_height+bx] ; row just below the object
    cmp ax, LAND_ROW
    jb uo_advance
    call land_object        ; caught or missed
uo_advance:
    add bx, 2
    cmp bx, NUM_OBJ*2
    jb uo_next
    call draw_objects       ; put them back at their new places
    pop bx
uo_exit:
    pop ax
    ret

; ---- data ----
score dw 0                  ; points collected this round
last_tick dw 0              ; value of [count] the objects were last moved at

; one entry per object: apple, banana, mango, bomb, tnt
obj_col      dw 0, 0, 0, 0, 0      ; column of the left edge
obj_row      dw -1, -1, -1, -1, -1 ; row of the top edge (-1 = not on screen)
obj_delay    dw 1, 1, 1, 1, 1      ; ticks left before it appears
obj_speed    dw 3, 3, 3, 3, 3      ; ticks per row while falling
obj_timer    dw 0, 0, 0, 0, 0      ; ticks since its last step
obj_width    dw 3, 3, 5, 5, 3
obj_height   dw 3, 3, 4, 5, 3
obj_points   dw 10, 5, 15, 0, 0    ; 0 = deadly (bomb, tnt)
obj_maxdelay dw 40, 40, 60, 80, 100 ; longest random wait (ticks) before each drop

%endif
