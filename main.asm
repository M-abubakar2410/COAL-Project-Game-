[org 0x0100]

jmp main

%include "clear.asm"
%include "start.asm"
%include "run.asm"
%include "end.asm"

main:

    call clrscr
    call start


    call clrscr
    sub sp,2 ;sp has been decremented in order to make the space for the final score
    call run

    
    call clrscr
    call end

wait_from_end_to_start:
    mov ah, 00h
    int 16h
    cmp al, 13
    je main
    jmp wait_from_end_to_start


    ; Exit program
    mov ax, 0x4c00
    int 21h
