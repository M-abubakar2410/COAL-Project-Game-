%ifndef RUN_H
%define RUN_H

; display part of the game round: everything that is drawn on the screen.
; The logic is split into one file per task:
%include "settings.asm"     ; constants
%include "random.asm"       ; random numbers
%include "timer.asm"        ; timer interrupt, round loop, end of round
%include "keyboard.asm"     ; arrow keys
%include "pot.asm"          ; pot movement
%include "clock.asm"        ; time left
%include "objects.asm"      ; falling objects, score points

run:
push bp ;bp has been pushed here in order to return the final score to the main program
mov bp,sp

; ---- 80x50 text mode ----
mov ax, 1112h
mov bl, 0
int 10h             ; 8x8 font -> 80x50
mov ax, 1003h
mov bl, 0
int 10h             ; blink off -> 16 background colours



; ======== top checker ========
mov di, 162
mov cx, 13
mov ax, 0x9020
rn_chk1: stosw
add di, 2
loop rn_chk1
mov di, 320
mov cx, 13
rn_chk2: stosw
add di, 2
loop rn_chk2
mov di, 270
mov cx, 4
rn_chk3: stosw
add di, 2
loop rn_chk3
mov di, 428
mov cx, 5
rn_chk4: stosw
add di, 2
loop rn_chk4

; ======== score box ========
mov di, 214
mov cx, 26
mov ax, 0xE020
rep stosw
mov di, 854
mov cx, 26
rep stosw
mov word [es:372], 0xE020
mov word [es:426], 0xE020
mov word [es:532], 0xE020
mov word [es:586], 0xE020
mov word [es:692], 0xE020
mov word [es:746], 0xE020

; ======== score text ========
mov si, run_str1
mov di, 552
mov cx, 6
mov ah, 0x0F
rn_txt1: lodsb
stosw
loop rn_txt1
mov si, run_str2
mov di, 566
mov cx, 1
mov ah, 0x0E
rn_txt2: lodsb
stosw
loop rn_txt2

; ======== time box ========
mov di, 288
mov cx, 13
mov ax, 0xE020
rep stosw
mov di, 928
mov cx, 13
rep stosw
mov word [es:446], 0xE020
mov word [es:474], 0xE020
mov word [es:606], 0xE020
mov word [es:634], 0xE020
mov word [es:766], 0xE020
mov word [es:794], 0xE020

; ======== time text ========
mov si, run_str3
mov di, 610
mov cx, 6
mov ah, 0x0F
rn_txt3: lodsb
stosw
loop rn_txt3
mov si, run_str4
mov di, 622
mov cx, 4
mov ah, 0x0E
rn_txt4: lodsb
stosw
loop rn_txt4

; ======== grass ========
mov di, 6880
mov cx, 80
mov ax, 0xA020
rep stosw
mov di, 7040
mov cx, 80
mov ax, 0x2020
rep stosw

; ======== soil ========
mov di, 7200
mov cx, 400
mov ax, 0x6020
rep stosw

; ======== soil dots ========
mov ax,0x4020
cld
mov di,7370
mov cx,7
group1 :
stosw
add di,22 
loop group1
mov di,7702
mov cx,6
group2 :
stosw
add di,22
loop group2

; ======== basket ========
mov word [pot_col], POT_START
call draw_pot               ; draws the basket and its weave at [pot_col]

; ======== falling objects ========
call init_objects           ; score = 0, random start delays

jmp hook
; ---- text data ----
run_str1 db 'SCORE:'
run_str2 db '0'
run_str3 db 'TIME: '
run_str4 db '1:59'

; ===================== drawing subroutines =====================
; ---- erase_pot: blank the 12 x 6 cells where the pot is ----
; nothing is drawn behind the pot, so erasing = writing empty cells
erase_pot:
    push ax
    push bx
    push cx
    push di
    push es
    cld
    mov ax, 0B800h
    mov es, ax
    mov di, [pot_col]
    shl di, 1               ; byte offset of the pot's left edge in a row
    add di, 5920            ; screen row 37
    mov ax, 0720h           ; empty cell (same as clrscr)
    mov bx, 6               ; 6 rows
ep_row:
    mov cx, 12              ; 12 columns
    rep stosw
    add di, 160 - 24        ; same column, next row
    dec bx
    jnz ep_row
    pop es
    pop di
    pop cx
    pop bx
    pop ax
    ret

; ---- draw_pot: basket + basket weave with its left edge at [pot_col] ----
draw_pot:
    push ax
    push bx
    push cx
    push di
    push es
    cld
    mov ax, 0B800h
    mov es, ax
    mov bx, [pot_col] ;pot_col == col number
    shl bx, 1 ;since we have 2 bytes in each cell
    add bx, 5920            ; BX = row 37 + pot_col -> left end of the rim since we have displayed the pot at row 37

    ; ======== basket ========
    mov di, bx
    mov cx, 12
    mov ax, 0xE020
    rep stosw
    lea di, [bx+162] ;fetching the next row address for the printing of pot
    mov cx, 10
    mov ax, 0x6020
    rep stosw
    lea di, [bx+322]
    mov cx, 10
    rep stosw
    lea di, [bx+484]
    mov cx, 8
    rep stosw
    lea di, [bx+644]
    mov cx, 8
    rep stosw
    lea di, [bx+806]
    mov cx, 6
    rep stosw

    ; ======== basket weave ========
    mov word [es:bx+164], 0xE020
    mov word [es:bx+168], 0xE020
    mov word [es:bx+172], 0xE020
    mov word [es:bx+176], 0xE020
    mov word [es:bx+180], 0xE020
    mov word [es:bx+322], 0xE020
    mov word [es:bx+326], 0xE020
    mov word [es:bx+330], 0xE020
    mov word [es:bx+334], 0xE020
    mov word [es:bx+338], 0xE020
    mov word [es:bx+484], 0xE020
    mov word [es:bx+488], 0xE020
    mov word [es:bx+492], 0xE020
    mov word [es:bx+496], 0xE020
    mov word [es:bx+646], 0xE020
    mov word [es:bx+650], 0xE020
    mov word [es:bx+654], 0xE020
    mov word [es:bx+658], 0xE020
    mov word [es:bx+808], 0xE020
    mov word [es:bx+812], 0xE020
    mov word [es:bx+816], 0xE020

    pop es
    pop di
    pop cx
    pop bx
    pop ax
    ret

; ---- obj_offset: BX = object number * 2 -> DI = screen offset of its top-left cell ----
obj_offset:
    push ax
    push dx
    mov ax, [obj_row+bx]
    mov dx, 160
    mul dx
    mov di, [obj_col+bx]
    shl di, 1
    add di, ax
    pop dx
    pop ax
    ret

; ---- erase_objects: blank the cells under every object on screen ----
erase_objects:
    push ax
    push bx
    push cx
    push dx
    push di
    push es
    cld
    mov ax, 0B800h
    mov es, ax
    mov ax, 0720h           ; empty cell (same as clrscr)
    xor bx, bx
eo_next:
    cmp word [obj_row+bx], -1
    je eo_skip
    call obj_offset         ; DI = screen offset (AX is preserved)
    mov dx, [obj_height+bx]
eo_row:
    mov cx, [obj_width+bx]
    push di
    rep stosw
    pop di
    add di, 160
    dec dx
    jnz eo_row
eo_skip:
    add bx, 2
    cmp bx, NUM_OBJ*2
    jb eo_next
    pop es
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; ---- draw_objects: draw every object that is on screen (0 in a sprite = see-through) ----
draw_objects:
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push es
    cld
    mov ax, 0B800h
    mov es, ax
    xor bx, bx
do_next:
    cmp word [obj_row+bx], -1
    je do_skip
    call obj_offset         ; DI = screen offset
    mov si, [obj_sprite+bx]
    mov dx, [obj_height+bx]
do_row:
    mov cx, [obj_width+bx]
    push di
do_cell:
    lodsw
    test ax, ax
    jz do_blank
    mov [es:di], ax
do_blank:
    add di, 2
    loop do_cell
    pop di
    add di, 160
    dec dx
    jnz do_row
do_skip:
    add bx, 2
    cmp bx, NUM_OBJ*2
    jb do_next
    pop es
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; ---- draw_score: AX = score, written as a decimal number in the score box ----
draw_score:
    push ax
    push bx
    push cx
    push dx
    push di
    push es
    mov bx, 0B800h
    mov es, bx
    mov bx, 10
    xor cx, cx
sc_div:
    xor dx, dx
    div bx                  ; DX = next digit (last digit first)
    push dx
    inc cx
    test ax, ax
    jnz sc_div
    mov di, 566             ; where the '0' after SCORE: is
sc_out:
    pop ax
    add al, '0'
    mov ah, 0x0E            ; yellow on black, like the TIME digits
    mov [es:di], ax
    add di, 2
    loop sc_out
    pop es
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; ---- draw_time: AX = seconds left, shown as M:SS in the time box ----
; the digits go over the '1:59' text (cells at 622, 626 and 628; 624 is the ':')
draw_time:
    push ax
    push bx
    push es
    mov bx, 0B800h
    mov es, bx
    mov bl, 60
    div bl                  ; AL = minutes, AH = seconds
    mov bh, ah              ; BH = seconds
    mov ah, 0x0E            ; yellow on black, like the TIME text
    add al, '0'
    mov [es:622], ax        ; minutes digit
    mov al, bh
    xor ah, ah
    mov bl, 10
    div bl                  ; AL = tens of seconds, AH = ones
    mov bh, ah              ; BH = ones
    mov ah, 0x0E
    add al, '0'
    mov [es:626], ax        ; tens digit
    mov al, bh
    add al, '0'
    mov [es:628], ax        ; ones digit
    pop es
    pop bx
    pop ax
    ret

; ---- data ----

; sprites: one word per cell (attribute, character); 0 = see-through
obj_sprite dw spr_apple, spr_banana, spr_mango, spr_bomb, spr_tnt

spr_apple:                                  ; 3 x 3
    dw 0x0000, 0xA020, 0x0000
    dw 0xC020, 0xC020, 0xC020
    dw 0xC020, 0xC020, 0xC020
spr_banana:                                 ; 3 x 3
    dw 0x0000, 0x0000, 0x6020
    dw 0x0000, 0xE020, 0xE020
    dw 0xE020, 0xE020, 0x0000
spr_mango:                                  ; 5 x 4
    dw 0x0000, 0x0000, 0xA020, 0xA020, 0x0000
    dw 0x0000, 0xE020, 0xE020, 0xE020, 0xC020
    dw 0xE020, 0xE020, 0xE020, 0xC020, 0xC020
    dw 0x0000, 0xE020, 0xE020, 0xE020, 0x0000
spr_bomb:                                   ; 5 x 5
    dw 0x0000, 0x0000, 0x0000, 0x6020, 0xE020
    dw 0x0000, 0x7020, 0x8020, 0x8020, 0x0000
    dw 0x8020, 0x8020, 0x8020, 0x8020, 0x8020
    dw 0x8020, 0x8020, 0x8020, 0x8020, 0x8020
    dw 0x0000, 0x8020, 0x8020, 0x8020, 0x0000
spr_tnt:                                    ; 3 x 3
    dw 0x4020, 0x4020, 0x4020
    dw 0x4F54, 0x4F4E, 0x4F54
    dw 0x4020, 0x4020, 0x4020

%endif