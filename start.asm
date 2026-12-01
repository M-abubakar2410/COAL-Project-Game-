%ifndef START_H
%define START_H
%include "draw.asm"

; two interleaved rows of 40 cells: DI = start of the first row, AX = cell
checker:
    call chk_row
    sub di, 2
chk_row:
    mov cx, 40
chk: stosw
    add di, 2
    loop chk
    ret

start:

; ---- 80x50 text mode ----
mov ax, 1112h
mov bl, 0
int 10h             ; 8x8 font -> 80x50 
;this part is making each char to have 8x8 size rather than 16x8
;due to this we will get 25 extra rows as 16/2 == 8 and 25*2 == 50
mov ax, 1003h
mov bl, 0
int 10h             ; blink off -> 16 background colours
;this part will redefine the functionality of blinking bit
;it will turn it off and now it will function like an intesity (brightness)bit for the background giving us bright and dark colors of background i.e. 16 
;colors 

mov ax, 0x9020      ; top and bottom checker
mov di, 162
call checker
mov di, 7522
call checker

mov si, start_shapes
call draw
mov si, start_texts
call text

;enter logic to move from start to run
wait_from_start_to_return:
    mov ah, 00h
    int 16h
    cmp al, 13
    jne wait_from_start_to_return
    ret

; ---- shapes: colour, then offset,width,height ----
start_shapes:
dw 0x1020  ; banner fill
dw 1764,76,9
dw 0
dw 0xE020  ; yellow: crown, banner frame, COLLECT FOR, lines, stars
dw 710,1,5, 718,2,5, 728,1,5, 870,2,4
dw 886,2,4, 968,29,1, 1030,3,3, 1044,3,3
dw 1054,29,1, 1190,10,2, 1604,76,1, 1762,1,9
dw 1916,1,9, 1928,1,7, 1928,3,1, 1936,1,7
dw 1936,3,1, 1940,1,7, 1944,1,7, 1952,1,7
dw 1960,1,7, 1960,3,1, 1968,1,7, 1968,3,1
dw 1976,3,1, 1978,1,7, 1986,1,7, 1986,3,1
dw 1994,1,7, 1994,3,1, 1998,1,7, 2002,1,7
dw 2002,2,1, 2006,1,4, 2440,3,1, 2466,3,1
dw 2482,2,2, 2806,1,2, 2888,3,1, 2896,3,1
dw 2904,3,1, 2912,3,1, 2920,3,1, 2928,3,1
dw 2954,3,1, 3204,76,1, 6132,1,4, 6188,1,4
dw 6406,19,1, 6448,5,1, 6450,1,3, 6450,3,2
dw 6454,1,3, 6504,5,1, 6506,1,3, 6506,3,2
dw 6510,1,3, 6518,19,1
dw 0
dw 0xF020  ; white: enter box
dw 4992,48,1, 5150,1,3, 5248,1,3, 5632,48,1
dw 0
dw 0xC020  ; red: FAT MAN!
dw 2012,1,7, 2012,3,1, 2020,1,7, 2020,2,1
dw 2024,1,7, 2028,3,1, 2030,1,7, 2038,1,7
dw 2046,1,7, 2050,1,7, 2050,2,1, 2054,1,7
dw 2058,1,7, 2066,1,7, 2070,1,5, 2198,2,1
dw 2204,2,1, 2218,2,1, 2362,1,1, 2382,1,1
dw 2492,3,1, 2500,3,1, 2530,3,1, 2544,1,1
dw 3030,1,1
dw 0
dw 0xA020  ; green: arrows
dw 3884,1,5, 3954,1,5, 4042,2,3, 4114,2,3
dw 4200,7,1, 4266,7,1
dw 0
dw 0

; ---- texts: offset, colour, string ----
start_texts:
dw 4218
db 0x0F, 'FOR LEFT', 0
dw 4246
db 0x0F, 'FOR RIGHT', 0
dw 5340
db 0x0F, 'PRESS ', 0
dw 5352
db 0x0A, 'ENTER', 0
dw 5362
db 0x0F, ' TO START', 0
dw 6460
db 0x0E, 'GET READY TO COLLECT!', 0
dw 0
%endif
