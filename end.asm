%ifndef END_H
%define END_H
%include "draw.asm"

printFinalScore:
    push ax
    push bx
    push cx
    push dx
    push di
    ; Row 28, Column 44
    ; Offset = 2 * (28 * 80 + 44)
    mov di, 4568
    mov ax, [finalScore]
    mov bx, 10
    mov cx, 0
convert:
    mov dx, 0
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne convert
display:
    pop ax
    add al, '0'
    mov ah, 0Fh
    stosw
    loop display
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

end:
push bp
mov bp,sp
mov ax,[bp+4]       ; the slot reserved by "sub sp,2" in main
pop bp
mov [finalScore],ax
; ---- 80x50 text mode ----
mov ax, 1112h
mov bl, 0
int 10h             ; 8x8 font -> 80x50
mov ax, 1003h
mov bl, 0
int 10h             ; blink off -> 16 background colours

mov si, end_shapes
call draw
mov si, end_texts
call text
call printFinalScore
ret 2

; ---- shapes: colour, then offset,width,height ----
end_shapes:
dw 0x4020  ; banner fill
dw 1608,72,13
dw 0
dw 0xE020  ; yellow: banner frame, GAME
dw 1448,72,1, 1606,1,13, 1752,1,13, 1934,5,1
dw 1952,3,1, 1964,2,9, 1974,2,9, 1980,2,9
dw 1980,7,1, 2092,2,7, 2102,2,1, 2110,2,1
dw 2116,2,1, 2124,3,2, 2132,3,2, 2268,2,7
dw 2278,2,7, 2284,5,1, 2290,1,2, 2580,1,1
dw 2582,2,4, 2588,7,1, 2620,5,1, 3214,5,1
dw 3260,7,1, 3688,72,1
dw 0
dw 0xC020  ; red: lines, sparks, OVER
dw 644,32,1, 732,32,1, 2008,5,1, 2022,2,5
dw 2032,2,5, 2038,2,9, 2038,7,1, 2054,2,9
dw 2054,6,1, 2080,1,1, 2166,2,7, 2176,2,7
dw 2224,2,3, 2238,1,1, 2242,1,1, 2396,1,1
dw 2560,2,1, 2678,5,1, 2694,6,1, 2700,2,2
dw 2716,2,1, 2824,2,2, 2830,2,2, 2882,1,1
dw 3022,2,1, 3036,1,1, 3040,1,1, 3146,3,1
dw 3148,1,2, 3184,2,2, 3198,1,1, 3288,5,1
dw 3318,7,1, 7204,32,1, 7292,32,1
dw 0
dw 0xF020  ; white: skulls, score box
dw 234,1,7, 234,6,2, 238,2,7, 244,1,7
dw 392,2,4, 404,2,4, 874,6,2, 4202,38,1
dw 4360,1,3, 4438,1,3, 4842,38,1, 6794,1,7
dw 6794,6,2, 6798,2,7, 6804,1,7, 6952,2,4
dw 6964,2,4, 7434,6,2
dw 0
dw 0xA020  ; green: enter box
dw 5318,42,1, 5476,1,3, 5562,1,3, 5958,42,1
dw 0
dw 0

; ---- texts: offset, colour, string ----
end_texts:
dw 4544
db 0x0F, 'YOUR SCORE:', 0
dw 5660
db 0x0F, 'PRESS', 0
dw 5672
db 0x0A, 'ENTER', 0
dw 5684
db 0x0F, 'TO START', 0
dw 0

finalScore dw 0
%endif
