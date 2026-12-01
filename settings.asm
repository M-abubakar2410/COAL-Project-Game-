%ifndef SETTINGS_H
%define SETTINGS_H

; settings (constants) shared by all the logic files of the game round

; ---- settings ----
POT_START equ 36        ; column of the pot's left edge when the round starts
POT_MIN   equ 0         ; leftmost column
POT_MAX   equ 68        ; rightmost column (80 columns - 12 wide pot)
POT_STEP  equ 2         ; columns moved per key press
TIME_START equ 119      ; seconds on the clock when a round starts (1:59)
ROUND_TICKS equ 1000   ; round length: 120 seconds * 18.2 timer ticks per second
POT_WIDTH equ 12        ; columns covered by the pot
NUM_OBJ   equ 5         ; falling objects: 0 apple, 1 banana, 2 mango, 3 bomb, 4 tnt
START_ROW equ 6         ; row where an object appears (just under the score/time boxes)
LAND_ROW  equ 37        ; row of the pot's rim - an object is caught/missed when it gets here

%endif
