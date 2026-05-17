[org 0x0100]
jmp start

timer_ticks: dw 0           
random_seed: dw 0           
timerisr: dd 0
distance_counter: dw 0
car_counter: dw 0
coin_counter: dw 0
oldisr: dd 0
buffer: times 80 dw 0
pause_buffer: times 240 dw 0 
distance: db 0
random_lane: db 0
playerwheel1:  dw 37
playerwheel2:  dw 43
playerwheel3:  dw 37
playerwheel4:  dw 43
playerbody:    dw 38
playerstrip1:  dw 39
playerstrip2:  dw 41
playermirror1: dw 39
playermirror2: dw 39
playermirror3: dw 41
collision: dw 0
tospawn: dw 1
gameoverarray: db 'GAME OVER', 0
restart_msg: db 'Press R to Restart or E to Exit', 0
totalcoins: db 0
coinheading: db 'TOTAL COINS COLLECTED: ', 0
scorearray: db 'SCORE (in kms): ', 0
carinterval: dw 40
speed_delay: dw 6
scorebuffer: times 5 dw 0
levelbuffer: times 7 dw 0
coinbuffer: times 8 dw 0
esc_flag: db 0
exit_msg: db 'Are you sure you want to exit? (Y/N)', 0
extended_key_flag: db 0
quitgame: dw 0
honking_enabled: db 0
last_levelup_distance: db 0
current_level: db 1
car_color_index: db 0
car_color: dw 0x05DB

game_name: db 'No Need For Speed', 0
develpors_msg db 'Developed By:', 0
Intro_line2: db '===================================', 0
Intro_line1: db '====================', 0
names_msg: db '    Names   :  M . Saad  | S.Sajjad      ', 0
roll_no_msg: db '    Roll_no :  24L-0754  | 24L-0865    ', 0
semester_msg: db 'Semester:Fall 2025', 0
start_msg: db 'Press any key to start...', 0
level_msg: db 'LVL:', 0

player:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   call CheckCoinCollision
   call CheckCollision
   mov ax, 0xB800
   mov es, ax
   wheel1:
      mov ax, 80
      mov bx, 20
      mul bx
      add ax, [playerwheel1]
      shl ax, 1
      mov di, ax
      mov ax, 0x00DB
      stosw
   wheel2:
      mov ax, 80
      mov bx, 20
      mul bx
      add ax, [playerwheel2]
      shl ax, 1
      mov di, ax
      mov ax, 0x00DB
      stosw
   wheel3:
      mov ax, 80
      mov bx, 22
      mul bx
      add ax, [playerwheel3]
      shl ax, 1
      mov di, ax
      mov ax, 0x00DB
      stosw
   wheel4:
      mov ax, 80
      mov bx, 22
      mul bx
      add ax, [playerwheel4]
      shl ax, 1
      mov di, ax
      mov ax, 0x00DB
      stosw
   body:
      mov ax, 80
      mov bx, 19
      mul bx
      add ax, [playerbody]
      shl ax, 1
      mov di, ax
      mov bl, 5
      player_body_row:
         mov cl, 5
         player_body_col:
            mov ax, 0x04DB
            stosw
            dec cl
            jnz player_body_col
         add di, (80 - 5) * 2
         dec bl
         jnz player_body_row
   strip1:
      mov ax, 80
      mov bx, 19
      mul bx
      add ax, [playerstrip1]
      shl ax, 1
      mov di, ax
      mov bl, 5
      strip1_row:
         mov cl, 1
         strip1_col:
            mov ax, 0x00DB
            stosw
            dec cl
            jnz strip1_col
         add di, (80 - 1) * 2
         dec bl
         jnz strip1_row
   strip2:
      mov ax, 80
      mov bx, 19
      mul bx
      add ax, [playerstrip2]
      shl ax, 1
      mov di, ax
      mov bl, 5
      strip2_row:
         mov cl, 1
         strip2_col:
            mov ax, 0x00DB
            stosw
            dec cl
            jnz strip2_col
         add di, (80 - 1) * 2
         dec bl
         jnz strip2_row
   mirror1:
      mov ax, 80
      mov bx, 20
      mul bx
      add ax, [playermirror1]
      shl ax, 1
      mov di, ax
      mov bl, 1
      mirror1_row:
         mov cl, 3
         mirror1_col:
            mov ax, 0x0BDB
            stosw
            dec cl
            jnz mirror1_col
         add di, (80 - 5) * 2
         dec bl
         jnz mirror1_row
   mirror2:
      mov ax, 80
      mov bx, 22
      mul bx
      add ax, [playermirror2]
      shl ax, 1
      mov di, ax
      mov bl, 1
      mirror2_row:
         mov cl, 1
         mirror2_col:
            mov ax, 0x0BDB
            stosw
            dec cl
            jnz mirror2_col
         add di, (80 - 1) * 2
         dec bl
         jnz mirror2_row
   mirror3:
      mov ax, 80
      mov bx, 22
      mul bx
      add ax, [playermirror3]
      shl ax, 1
      mov di, ax
      mov bl, 1
      mirror3_row:
         mov cl, 1
         mirror3_col:
            mov ax, 0x0BDB
            stosw
            dec cl
            jnz mirror3_col
         add di, (80 - 1) * 2
         dec bl
         jnz mirror3_row
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret

background:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   gb:
      mov di, 0
      mov cx, 2000
      mov ax, 0x7ADB
      rep stosw
   road:
      mov di, (80 - 60) * 2
      mov bl, 25
      road_row:
         mov cl, 40
         road_col:
            mov ax, 0x08DB
            mov [es:di], ax
            add di, 2
            dec cl
            jnz road_col
         add di, (80 - 40) * 2
         dec dl
         jnz road_row
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret

lanes:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   lane1:
      mov di, (80 - 47) * 2
      mov bl, 7
      lane1_row:
         mov cl, 1
         lane1_col:
            mov ax, 0x0fDB
            mov [es:di], ax
            add di, 160
            mov [es:di], ax
            add di, 160
            mov [es:di], ax
            add di, 2
            dec cl
            jnz lane1_col
         add di, (80 - 1) * 2
         add di, 160
         dec bl
         jnz lane1_row
   lane2:
      mov di, (80 - 33) * 2
      mov bl, 25
      lane2_row:
         mov cl, 1
         lane2_col:
            mov ax, 0x0fDB
            mov [es:di], ax
            add di, 160
            mov [es:di], ax
            add di, 160
            mov [es:di], ax
            add di, 2
            dec cl
            jnz lane2_col
         add di, (80 - 1) * 2
         add di, 160
         dec bl
         jnz lane2_row
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret

footpaths:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   footpathleft1:
      mov ax, 0xB800
      mov di, (18) * 2
      mov bl, 26
      rail1row:
         mov cl, 2
         rail1col:
            mov ax, 0x0CDB
            stosw
            dec cl
            jnz rail1col
         add di, (80 - 1) * 4
         sub bl, 2
         jnz rail1row
   footpathleft2:
      mov di, ((80 * 1) + 18) * 2
      mov bl, 26
      railrow:
         mov cl, 2
         railcol:
            mov ax, 0x00DB
            stosw
            dec cl
            jnz railcol
         add di, (80 - 1) * 4
         sub bl, 2
         jnz railrow
   footpathright1:
      mov di, (60) * 2
      mov bl, 26
      rairow:
         mov cl, 2
         raicol:
            mov ax, 0x0CDB
            stosw
            dec cl
            jnz raicol
         add di, (80 - 1) * 4
         sub bl, 2
         jnz rairow
   footpathright2:
      mov di, ((80 * 1) + 60) * 2
      mov bl, 26
      rarow:
         mov cl, 2
         raol:
            mov ax, 0x00DB
            stosw
            dec cl
            jnz raol
         add di, (80 - 1) * 4
         sub bl, 2
         jnz rarow
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret

trees:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   t1:
      mov di, ((80 * 1) + 12) * 2
      mov bl, 5
      mov ch, 1
      t1_row:
         mov cl, ch
         t1_col:
            mov ah, 0x02
            mov al, 219
            stosw
            dec cl
            jnz t1_col
         mov dx, 0
         mov dl, 80
         push cx
         inc ch
         sub dl, ch
         shl dl, 1
         add di, dx
         pop cx
         add ch, 2
         dec bl
         jnz t1_row
      mov di, ((80 * (1 + 5)) + 12) * 2
      mov ax, 0x6020
      mov [es:di], ax
   t2:
      mov di, ((80 * 18) + 12) * 2
      mov bl, 5
      mov ch, 1
      t2_row:
         mov cl, ch
         t2_col:
            mov ax, 0x02DB
            stosw
            dec cl
            jnz t2_col
         mov dx, 0
         mov dl, 80
         push cx
         inc ch
         sub dl, ch
         shl dl, 1
         add di, dx
         pop cx
         add ch, 2
         dec bl
         jnz t2_row
      mov di, ((80 * (18 + 5)) + 12) * 2
      mov ax, 0x6020
      mov [es:di], ax
   t3:
      mov di, ((80 * 4) + 4) * 2
      mov bl, 4
      mov ch, 1
      t3_row:
         mov cl, ch
         t3_col:
            mov ax, 0x02DB
            stosw
            dec cl
            jnz t3_col
         mov dx, 0
         mov dl, 80
         push cx
         inc ch
         sub dl, ch
         shl dl, 1
         add di, dx
         pop cx
         add ch, 2
         dec bl
         jnz t3_row
      mov di, ((80 * (4 + 4)) + 4) * 2
      mov ax, 0x6020
      mov [es:di], ax
   t4:
      mov di, ((80 * 16) + 5) * 2
      mov bl, 4
      mov ch, 1
      t4_row:
         mov cl, ch
         t4_col:
            mov ax, 0x02DB
            stosw
            dec cl
            jnz t4_col
         mov dx, 0
         mov dl, 80
         push cx
         inc ch
         sub dl, ch
         shl dl, 1
         add di, dx
         pop cx
         add ch, 2
         dec bl
         jnz t4_row
      mov di, ((80 * (16 + 4)) + 5) * 2
      mov ax, 0x6020
      mov [es:di], ax
   t9:
      mov di, ((80 * 9) + 9) * 2
      mov bl, 5
      mov ch, 1
      t9_row:
         mov cl, ch
         t9_col:
            mov ax, 0x02DB
            stosw
            dec cl
            jnz t9_col
         mov dx, 0
         mov dl, 80
         push cx
         inc ch
         sub dl, ch
         shl dl, 1
         add di, dx
         pop cx
         add ch, 2
         dec bl
         jnz t9_row
      mov di, ((80 * (9 + 5)) + 9) * 2
      mov ax, 0x6020
      mov [es:di], ax
   t5:
      mov di, ((80 * 1) + 67) * 2
      mov bl, 5
      mov ch, 1
      t5_row:
         mov cl, ch
         t5_col:
            mov ax, 0x02DB
            stosw
            dec cl
            jnz t5_col
         mov dx, 0
         mov dl, 80
         push cx
         inc ch
         sub dl, ch
         shl dl, 1
         add di, dx
         pop cx
         add ch, 2
         dec bl
         jnz t5_row
      mov di, ((80 * (1 + 5)) + 67) * 2
      mov ax, 0x6020
      mov [es:di], ax
   t6:
      mov di, ((80 * 17) + 67) * 2
      mov bl, 5
      mov ch, 1
      t6_row:
         mov cl, ch
         t6_col:
            mov ax, 0x02DB
            stosw
            dec cl
            jnz t6_col
         mov dx, 0
         mov dl, 80
         push cx
         inc ch
         sub dl, ch
         shl dl, 1
         add di, dx
         pop cx
         add ch, 2
         dec bl
         jnz t6_row
      mov di, ((80 * (17 + 5)) + 67) * 2
      mov ax, 0x6020
      mov [es:di], ax
   t7:
      mov di, ((80 * 4) + 75) * 2
      mov bl, 4
      mov ch, 1
      t7_row:
         mov cl, ch
         t7_col:
            mov ax, 0x02DB
            stosw
            dec cl
            jnz t7_col
         mov dx, 0
         mov dl, 80
         push cx
         inc ch
         sub dl, ch
         shl dl, 1
         add di, dx
         pop cx
         add ch, 2
         dec bl
         jnz t7_row
      mov di, ((80 * (4 + 4)) + 75) * 2
      mov ax, 0x6020
      mov [es:di], ax
   t8:
      mov di, ((80 * 16) + 75) * 2
      mov bl, 4
      mov ch, 1
      t8_row:
         mov cl, ch
         t8_col:
            mov ax, 0x02DB
            stosw
            dec cl
            jnz t8_col
         mov dx, 0
         mov dl, 80
         push cx
         inc ch
         sub dl, ch
         shl dl, 1
         add di, dx
         pop cx
         add ch, 2
         dec bl
         jnz t8_row
      mov di, ((80 * (16 + 4)) + 75) * 2
      mov ax, 0x6020
      mov [es:di], ax
   t10:
      mov di, ((80 * 9) + 69) * 2
      mov bl, 4
      mov ch, 1
      t10_row:
         mov cl, ch
         t10_col:
            mov ax, 0x02DB
            stosw
            dec cl
            jnz t10_col
         mov dx, 0
         mov dl, 80
         push cx
         inc ch
         sub dl, ch
         shl dl, 1
         add di, dx
         pop cx
         add ch, 2
         dec bl
         jnz t10_row
      mov di, ((80 * (9 + 4)) + 69) * 2
      mov ax, 0x6020
      mov [es:di], ax
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret

stones:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   mov di, 162
   mov ah, 0x26
   mov al, 178
   mov [es:di], ax
   add di, 2
   mov [es:di], ax
   mov di, 634
   mov [es:di], ax
   add di, 2
   mov [es:di], ax
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret

scrolldown:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   mov ax, 0xB800
   mov es, ax
   leftlane_clear:
      mov ax, 80
      mov bx, 24
      mul bx
      add ax, 22
      shl ax, 1
      mov di, ax
      mov ax, 0x08DB
      mov cx, 9
      rep stosw
   middlelane_clear:
      mov ax, 80
      mov bx, 24
      mul bx
      add ax, 35
      shl ax, 1
      mov di, ax
      mov ax, 0x08DB
      mov cx, 9
      rep stosw
   rightlane_clear:
      mov ax, 80
      mov bx, 24
      mul bx
      add ax, 49
      shl ax, 1
      mov di, ax
      mov ax, 0x08DB
      mov cx, 9
      rep stosw
   mov ax, 80
   mov bx, 24
   mul bx
   shl ax, 1
   mov si, ax
   mov ax, 0xB800
   mov ds, ax
   mov ax, cs
   mov es, ax
   mov di, buffer
   mov cx, 80
   cld
   rep movsw
   mov ax, 0xB800
   mov es, ax
   mov ds, ax
   mov si, 3838
   mov di, 3998
   mov cx, 24
   std
   scroll_lines:
      push cx
      mov cx, 80
      rep movsw
      pop cx
      loop scroll_lines
   mov ax, cs
   mov ds, ax
   mov si, buffer
   mov ax, 0xB800
   mov es, ax
   mov di, 0
   mov cx, 80
   cld
   rep movsw
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret

clrscr:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   mov ax, 0xb800
   mov es, ax
   mov di, 0
   mov cx, 2000
   mov ax, 0x0720
   nextcahr:
      stosw
      loop nextcahr
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret

clearCar:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   mov ax, 80
   mov bx, 19
   mul bx
   add ax, [playerwheel1]
   shl ax, 1
   mov di, ax
   mov bl, 6
   clearCar_row:
      mov cl, 9
      clearCar_col:
         mov ax, 0x08DB
         stosw
         dec cl
         jnz clearCar_col
      add di, (80 - 9) * 2
      dec bl
      jnz clearCar_row
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret

clearScoreboard:
   push ax
   push cx
   push di
   push es
   mov cx, 5
   mov di, (1 * 80 + 62) * 2
   mov ax, 0x7ADB
   rep stosw
   pop es
   pop di
   pop cx
   pop ax
ret

delay:
    push bp
    mov bp, sp
    push ax
    push cx
    push dx
    
    mov ax, [speed_delay]   
    or ax, ax
    jz done                

    mov dx, ax              
    outer:
        mov cx, 0x7FFF          
    inner:
        loop inner              
        dec dx
        jnz outer

   done:
       pop dx
       pop cx
       pop ax
       pop bp
       ret

scoreboard:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   mov ax, 0xB800
   mov es, ax
   mov ax, 0
   mov al, [distance]
   mov bx, 10
   mov cx, 0
   nextdigit:
      mov dx, 0
      div bx
      add dl, 0x30
      push dx
      inc cx
      cmp ax, 0
      jnz nextdigit
      cmp cx, 0
      jne digits_pushed
      mov dl, 0x30
      mov dh, 0
      push dx
      mov cx, 1
   digits_pushed:
      mov di, (1 * 80 + 63) * 2
      push ax
      mov ax, cx
      dec ax
      shl ax, 1
      sub di, ax
      pop ax
   nextprint:
      pop dx
      mov dh, 0x30
      mov [es:di], dx
      add di, 2
      loop nextprint
      add di, 2
      mov al, 'K'
      mov ah, 0x30
      mov [es:di], ax
      add di, 2
      mov al, 'M'
      mov ah, 0x30
      mov [es:di], ax
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret
storescorebuffer:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   push cs
   pop es
   mov ax, 0xb800
   mov ds, ax
   mov ax, 80
   add ax, 63
   shl ax, 1
   mov si, ax
   mov di, scorebuffer
   mov cx, 5
   rep movsw
   mov ax, 160             
   add ax, 61              
   shl ax, 1               
   mov si, ax
   mov di, levelbuffer
   mov cx, 7
   rep movsw
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret

printscorebuffer:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   push cs
   pop ds
   mov ax, 0xb800
   mov es, ax
   mov ax, 80
   add ax, 63
   shl ax, 1
   mov di, ax
   mov si, scorebuffer
   mov cx, 5
   rep movsw
   mov ax, 160
   add ax, 61
   shl ax, 1
   mov di, ax
   mov si, levelbuffer
   mov cx, 7
   rep movsw
   
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret

coinprinting:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   mov ax, 0xB800
   mov es, ax
   mov ax, 0
   mov al, [totalcoins]
   mov bx, 10
   mov cx, 0
   nextdigitcoins:
      mov dx, 0
      div bx
      add dl, 0x30
      push dx
      inc cx
      cmp ax, 0
      jnz nextdigitcoins
      cmp cx, 0
      jne digits_pushedcoins
      mov dl, 0x30
      mov dh, 0
      push dx
      mov cx, 1
   digits_pushedcoins:
      mov di, (80 + 10) * 2
      push ax
      mov ax, cx
      dec ax
      shl ax, 1
      sub di, ax
      pop ax
   nextprintcoins:
      pop dx
      mov dh, 0x30
      mov [es:di], dx
      add di, 2
      loop nextprintcoins
      add di, 2
      mov al, 'C'
      mov ah, 0x30
      mov [es:di], ax
      add di, 2
      mov al, 'O'
      mov ah, 0x30
      mov [es:di], ax
      add di, 2
      mov al, 'I'
      mov ah, 0x30
      mov [es:di], ax
      add di, 2
      mov al, 'N'
      mov ah, 0x30
      mov [es:di], ax
      add di, 2
      mov al, 'S'
      mov ah, 0x30
      mov [es:di], ax
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret

clearcoinscard:
   push ax
   push cx
   push di
   push es
   mov cx, 8
   mov di, (80 + 9) * 2
   mov ax, 0x7ADB
   rep stosw
   pop es
   pop di
   pop cx
   pop ax
ret

storecoinbuffer:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   push cs
   pop es
   mov ax, 0xb800
   mov ds, ax
   mov ax, 80
   add ax, 9
   shl ax, 1
   mov si, ax
   mov di, coinbuffer
   mov cx, 8
   rep movsw
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret

printcoinbuffer:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   push cs
   pop ds
   mov ax, 0xb800
   mov es, ax
   mov ax, 80
   add ax, 9
   shl ax, 1
   mov di, ax
   mov si, coinbuffer
   mov cx, 8
   rep movsw
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret

get_random_lane:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   mov ah, 00h
   int 1Ah
   mov ax, dx
   xor ax, [random_seed]
   xor al, ch
   xor al, cl
   mov [random_seed], ax
   xor dx, dx
   mov bx, 3
   div bx
   mov [random_lane], dl
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
ret

update_distance:
   inc byte [distance]
   xor cx, cx
ret

pick_car_color:
   push ax
   push bx
   mov al, [car_color_index]
   mov bl, al
   xor bh, bh
   cmp bl, 0
   je col0
   cmp bl, 1
   je col1
   cmp bl, 2
   je col2
   cmp bl, 3
   je col3
   cmp bl, 4
   je col4
   mov word [car_color], 0x01DB
   jmp col_done
   col0:
      mov word [car_color], 0x05DB
      jmp col_done
   col1:
      mov word [car_color], 0x06DB
      jmp col_done
   col2:
      mov word [car_color], 0x03DB
      jmp col_done
   col3:
      mov word [car_color], 0x09DB
      jmp col_done
   col4:
      mov word [car_color], 0x0DDB
   col_done:
   inc byte [car_color_index]
   cmp byte [car_color_index], 5
   jl col_exit
   mov byte [car_color_index], 0
   col_exit:
   pop bx
   pop ax
ret

obstacle_car:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   call pick_car_color
   mov al, [random_lane]
   cmp al, 0
   je lane_left
   cmp al, 1
   je lane_middle
   mov dx, 52
   jmp set_base
   lane_left:
      mov dx, 24
      jmp set_base
   lane_middle:
      mov dx, 38
   set_base:
   carorcoinpresencecheck1:
      mov ax, 0
      add ax, dx
      shl ax, 1
      mov di, ax
      mov bl, 5
   check_row:
      mov cl, 5
   check_col:
      cmp word [es:di], 0x0EDB
      jz obstaclereturn
      mov ax, [car_color]
      cmp word [es:di], ax
      jz obstaclereturn
      add di, 2
      dec cl
      jnz check_col
      add di, (80 - 5) * 2
      dec bl
      jnz check_row
   wheel11:
      push dx
      sub dx, 1
      mov ax, 80
      add ax, dx
      shl ax, 1
      mov di, ax
      pop dx
      mov ax, 0x00DB
      stosw
   wheel22:
      push dx
      add dx, 5
      mov ax, 80
      add ax, dx
      shl ax, 1
      mov di, ax
      pop dx
      mov ax, 0x00DB
      stosw
   wheel33:
      push dx
      sub dx, 1
      mov ax, 240
      add ax, dx
      shl ax, 1
      mov di, ax
      pop dx
      mov ax, 0x00DB
      stosw
   wheel44:
      push dx
      add dx, 5
      mov ax, 240
      add ax, dx
      shl ax, 1
      mov di, ax
      pop dx
      mov ax, 0x00DB
      stosw
   bodyob:
      mov ax, 0
      add ax, dx
      shl ax, 1
      mov di, ax
      mov bl, 5
   obstacle_body_row:
      mov cl, 5
   obstacle_body_col:
      mov ax, [car_color]
      stosw
      dec cl
      jnz obstacle_body_col
      add di, (80 - 5) * 2
      dec bl
      jnz obstacle_body_row
   strip11:
      push dx
      add dx, 1
      mov ax, 0
      add ax, dx
      shl ax, 1
      mov di, ax
      pop dx
      mov bl, 5
   strip11_row:
      mov cl, 1
   strip11_col:
      mov ax, 0x00DB
      stosw
      dec cl
      jnz strip11_col
      add di, (80 - 1) * 2
      dec bl
      jnz strip11_row
   strip22:
      push dx
      add dx, 3
      mov ax, 0
      add ax, dx
      shl ax, 1
      mov di, ax
      pop dx
      mov bl, 5
   strip22_row:
      mov cl, 1
   strip22_col:
      mov ax, 0x00DB
      stosw
      dec cl
      jnz strip22_col
      add di, (80 - 1) * 2
      dec bl
      jnz strip22_row
   mirror11:
      push dx
      add dx, 1
      mov ax, 80
      add ax, dx
      shl ax, 1
      mov di, ax
      pop dx
      mov bl, 1
   mirror11_row:
      mov cl, 3
   mirror11_col:
      mov ax, 0x0BDB
      stosw
      dec cl
      jnz mirror11_col
      add di, (80 - 3) * 2
      dec bl
      jnz mirror11_row
   mirror22:
      push dx
      add dx, 1
      mov ax, 240
      add ax, dx
      shl ax, 1
      mov di, ax
      pop dx
      mov bl, 1
   mirror22_row:
      mov cl, 1
   mirror22_col:
      mov ax, 0x0BDB
      stosw
      dec cl
      jnz mirror22_col
      add di, (80 - 1) * 2
      dec bl
      jnz mirror22_row
   mirror33:
      push dx
      add dx, 3
      mov ax, 240
      add ax, dx
      shl ax, 1
      mov di, ax
      pop dx
      mov bl, 1
   mirror33_row:
      mov cl, 1
   mirror33_col:
      mov ax, 0x0BDB
      stosw
      dec cl
      jnz mirror33_col
      add di, (80 - 1) * 2
      dec bl
      jnz mirror33_row
   obstaclereturn:
      pop es
      pop ds
      pop di
      pop si
      pop dx
      pop cx
      pop bx
      pop ax
      pop bp
ret

play_honk:
   push ax
   push cx
   mov al, 0xB6
   out 0x43, al
   mov al, 0xF6
   out 0x42, al
   mov al, 0x08
   out 0x42, al
   in al, 0x61
   or al, 0x03
   out 0x61, al
   mov cx, 0xFFFF
   honk1_wait:
      loop honk1_wait
   in al, 0x61
   and al, 0xFC
   out 0x61, al
   mov cx, 0x3FFF
   honk_gap:
      loop honk_gap
   mov al, 0xB6
   out 0x43, al
   mov al, 0xF6
   out 0x42, al
   mov al, 0x08
   out 0x42, al
   in al, 0x61
   or al, 0x03
   out 0x61, al
   mov cx, 0xFFFF
   honk2_wait:
      loop honk2_wait
   in al, 0x61
   and al, 0xFC
   out 0x61, al
   pop cx
   pop ax
ret

play_coin_sound:
   push ax
   push cx
   mov al, 0xB6
   out 0x43, al
   mov al, 0xC4
   out 0x42, al
   mov al, 0x07
   out 0x42, al
   in al, 0x61
   or al, 0x03
   out 0x61, al
   mov cx, 0x5FFF
   coin_wait1:
      loop coin_wait1
   mov al, 0xB6
   out 0x43, al
   mov al, 0xA9
   out 0x42, al
   mov al, 0x04
   out 0x42, al
   mov cx, 0x7FFF
   coin_wait2:
      loop coin_wait2
   in al, 0x61
   and al, 0xFC
   out 0x61, al
   pop cx
   pop ax
ret

play_crash_sound:
   push ax
   push bx
   push cx
   push dx
   mov al, 0xB6
   out 0x43, al
   mov al, 0xA6
   out 0x42, al
   mov al, 0x0B
   out 0x42, al
   in al, 0x61
   or al, 0x03
   out 0x61, al
   mov cx, 0xFFFF
   crash_w1: loop crash_w1
   mov al, 0xB6
   out 0x43, al
   mov al, 0x90
   out 0x42, al
   mov al, 0x0E
   out 0x42, al
   mov cx, 0xFFFF
   crash_w2: loop crash_w2
   mov al, 0xB6
   out 0x43, al
   mov al, 0xED
   out 0x42, al
   mov al, 0x11
   out 0x42, al
   mov cx, 0xEFFF
   crash_w3: loop crash_w3
   mov al, 0xB6
   out 0x43, al
   mov al, 0x32
   out 0x42, al
   mov al, 0x16
   out 0x42, al
   mov cx, 0xEFFF
   crash_w4: loop crash_w4
   mov al, 0xB6
   out 0x43, al
   mov al, 0x6B
   out 0x42, al
   mov al, 0x1B
   out 0x42, al
   mov cx, 0xDFFF
   crash_w5: loop crash_w5
   mov al, 0xB6
   out 0x43, al
   mov al, 0xDA
   out 0x42, al
   mov al, 0x23
   out 0x42, al
   mov cx, 0xDFFF
   crash_w6: loop crash_w6
   in al, 0x61
   and al, 0xFC
   out 0x61, al
   pop dx
   pop cx
   pop bx
   pop ax
ret

kbisr:
   push ax
   push es
   in al, 0x60
   cmp byte [cs:extended_key_flag], 1
   je handle_extended_key
   cmp al, 0x01
   je esc_pressed
   cmp al, 0x23
   je h_pressed
   cmp al, 0xE0
   je set_extended_flag
   mov al, 0x20
   out 0x20, al
   pop es
   pop ax
   iret
   esc_pressed:
      mov byte [cs:esc_flag], 1
      mov al, 0x20
      out 0x20, al
      pop es
      pop ax
      iret
   h_pressed:
      cmp byte [cs:honking_enabled], 1
      jne h_done
      cmp byte [cs:esc_flag], 1
      je h_done
      cmp word [cs:collision], 1
      je h_done
      call play_honk
   h_done:
      mov al, 0x20
      out 0x20, al
      pop es
      pop ax
      iret
   set_extended_flag:
      mov byte [cs:extended_key_flag], 1
      mov al, 0x20
      out 0x20, al
      pop es
      pop ax
      iret
   handle_extended_key:
      mov byte [cs:extended_key_flag], 0
      cmp al, 0x4B
      je leftarrowpressed
      cmp al, 0x4D
      je rightarrowpressed
      mov al, 0x20
      out 0x20, al
      pop es
      pop ax
      iret
   leftarrowpressed:
      call playertoleft
      mov al, 0x20
      out 0x20, al
      pop es
      pop ax
      iret
   rightarrowpressed:
      call playertoright
      mov al, 0x20
      out 0x20, al
      pop es
      pop ax
      iret

playertoleft:
   call clearCar
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   cmp word [playerwheel1], 23
   jz returnl
   sub word [playerwheel1], 14
   sub word [playerwheel2], 14
   sub word [playerwheel3], 14
   sub word [playerwheel4], 14
   sub word [playerbody], 14
   sub word [playerstrip1], 14
   sub word [playerstrip2], 14
   sub word [playermirror1], 14
   sub word [playermirror2], 14
   sub word [playermirror3], 14
   call player
   returnl:
      pop es
      pop ds
      pop di
      pop si
      pop dx
      pop cx
      pop bx
      pop ax
      pop bp
      ret

playertoright:
   call clearCar
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   cmp word [playerwheel1], 51
   jz returnr
   add word [playerwheel1], 14
   add word [playerwheel2], 14
   add word [playerwheel3], 14
   add word [playerwheel4], 14
   add word [playerbody], 14
   add word [playerstrip1], 14
   add word [playerstrip2], 14
   add word [playermirror1], 14
   add word [playermirror2], 14
   add word [playermirror3], 14
   call player
   returnr:
      pop es
      pop ds
      pop di
      pop si
      pop dx
      pop cx
      pop bx
      pop ax
      pop bp
      ret

CheckCollision:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push es
   push ds
   mov ax, 80
   mov bx, 19
   mul bx
   add ax, [playerbody]
   shl ax, 1
   mov bx, ax
   mov di, ax
   mov ax, [car_color]
   cmp word [es:di], ax
   jz togglecollision
   mov ax, 80
   mov bx, 23
   mul bx
   add ax, [playerbody]
   shl ax, 1
   mov di, ax
   mov ax, [car_color]
   cmp word [es:di], ax
   jz togglecollision
   jmp check_all_colors
   togglecollision:
      mov word [collision], 1
      mov byte [honking_enabled], 0
      call play_crash_sound
      jmp end
   check_all_colors:
      mov di, bx
      cmp word [es:di], 0x05DB
      jz togglecollision
      cmp word [es:di], 0x06DB
      jz togglecollision
      cmp word [es:di], 0x03DB
      jz togglecollision
      cmp word [es:di], 0x09DB
      jz togglecollision
      cmp word [es:di], 0x0DDB
      jz togglecollision
      cmp word [es:di], 0x01DB
      jz togglecollision
      mov ax, 80
      mov bx, 23
      mul bx
      add ax, [playerbody]
      shl ax, 1
      mov di, ax
      cmp word [es:di], 0x05DB
      jz togglecollision
      cmp word [es:di], 0x06DB
      jz togglecollision
      cmp word [es:di], 0x03DB
      jz togglecollision
      cmp word [es:di], 0x09DB
      jz togglecollision
      cmp word [es:di], 0x0DDB
      jz togglecollision
      cmp word [es:di], 0x01DB
      jz togglecollision
   end:
      pop ds
      pop es
      pop di
      pop si
      pop dx
      pop cx
      pop bx
      pop ax
      pop bp
      ret

printstr:
   push bp
   mov bp, sp
   push es
   push ax
   push cx
   push si
   push di
   push ds
   pop es
   mov di, [bp + 4]
   mov cx, 0xffff
   xor al, al
   repne scasb
   mov ax, 0xffff
   sub ax, cx
   dec ax
   jz exit
   mov cx, ax
   mov ax, 0xb800
   mov es, ax
   mov al, 80
   mul byte [bp + 10]
   add ax, [bp + 8]
   shl ax, 1
   mov di, ax
   mov si, [bp + 4]
   mov ah, [bp + 6]
   cld
   nextchar:
      lodsb
      stosw
      loop nextchar
   exit:
      pop di
      pop si
      pop cx
      pop ax
      pop es
      pop bp
      ret 8

coin:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push es
   push ds
   mov al, [random_lane]
   cmp al, 0
   je lane_left_coin
   cmp al, 1
   je lane_middle_coin
   mov dx, 54
   jmp set_base_coin
   lane_left_coin:
      mov dx, 26
      jmp set_base_coin
   lane_middle_coin:
      mov dx, 40
   set_base_coin:
   carorcoinpresencecheck:
      mov ax, 0
      add ax, dx
      shl ax, 1
      mov di, ax
      mov bl, 5
      checkrow:
         mov cl, 5
      checkcol:
         cmp word [es:di], 0x0EDB
         jz coinreturn
         cmp word [es:di], 0x05DB
         jz coinreturn
         cmp word [es:di], 0x06DB
         jz coinreturn
         cmp word [es:di], 0x03DB
         jz coinreturn
         cmp word [es:di], 0x09DB
         jz coinreturn
         cmp word [es:di], 0x0DDB
         jz coinreturn
         cmp word [es:di], 0x01DB
         jz coinreturn
         add di, 2
         dec cl
         jnz checkcol
         add di, (80 - 5) * 2
         dec bl
         jnz checkrow
   xor ax, ax
   add ax, dx
   shl ax, 1
   mov di, ax
   mov ax, 0x0EDB
   stosw
   coinreturn:
      pop ds
      pop es
      pop di
      pop si
      pop dx
      pop cx
      pop bx
      pop ax
      pop bp
      ret

CheckCoinCollision:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push es
   push ds
   mov ax, 80
   mov bx, 19
   mul bx
   add ax, [playerbody]
   shl ax, 1
   mov di, ax
   mov bx, 5
   rowcheck:
      mov cx, 5
      colcheck:
         cmp word [es:di], 0x0EDB
         jz updatecoin
         add di, 2
         dec cx
         jnz colcheck
      dec bx
      jnz rowcheck
      jz returncoin
   updatecoin:
      add byte [totalcoins], 1
      call play_coin_sound
   returncoin:
      pop ds
      pop es
      pop di
      pop si
      pop dx
      pop cx
      pop bx
      pop ax
      pop bp
ret

printnumbers:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push ds
   push es
   mov ax, 0xB800
   mov es, ax
   xor ax, ax
   mov al, [bp + 10]
   mov bx, 10
   mov cx, 0
   nextdigitnum:
      xor dx, dx
      div bx
      add dl, 0x30
      push dx
      inc cx
      cmp ax, 0
      jnz nextdigitnum
   cmp cx, 0
   jne digits_pushed_num
   mov dl, 0x30
   xor dh, dh
   push dx
   mov cx, 1
   digits_pushed_num:
      mov ax, 80
      mul byte [bp + 8]
      add ax, [bp + 6]
      shl ax, 1
      mov di, ax
      mov ah, [bp + 4]
   nextprintnum:
      pop dx
      mov al, dl
      stosw
      loop nextprintnum
   pop es
   pop ds
   pop di
   pop si
   pop dx
   pop cx
   pop bx
   pop ax
   pop bp
   ret 8

print_at:
   mov ah, 0x02
   mov bh, 0
   int 0x10
   print_loop:
      lodsb
      cmp al, 0
      je print_done
      mov ah, 0x09
      mov bh, 0
      mov cx, 1
      int 0x10
      inc dl
      mov ah, 0x02
      mov bh, 0
      int 0x10
      jmp print_loop
   print_done:
      ret

intro_screen:
   push ax
   push bx
   push dx
   push si
   mov ax, 0x0600
   mov bh, 0x07
   xor cx, cx
   mov dx, 0x184F
   int 0x10
   mov dh, 2
   mov dl, 28
   mov bl, 0x0E
   mov si, Intro_line1
   call print_at
   mov dh, 3
   mov dl, 30
   mov bl, 0x0A
   mov si, game_name
   call print_at
   mov dh, 4
   mov dl, 28
   mov bl, 0x0E
   mov si, Intro_line1
   call print_at
   mov dh, 6
   mov dl, 32
   mov bl, 0x0E
   mov si, develpors_msg
   call print_at
   mov dh, 7
   mov dl, 22
   mov bl, 0x0E
   mov si, Intro_line2
   call print_at
   mov dh, 8
   mov dl, 20
   mov bl, 0x0D
   mov si, names_msg
   call print_at
   mov dh, 9
   mov dl, 20
   mov bl, 0x0D
   mov si, roll_no_msg
   call print_at
   mov dh, 10
   mov dl, 22
   mov bl, 0x0E
   mov si, Intro_line2
   call print_at
   mov dh, 12
   mov dl, 28
   mov bl, 0x0E
   mov si, Intro_line1
   call print_at
   mov dh, 13
   mov dl, 29
   mov bl, 0x0A
   mov si, semester_msg
   call print_at
   mov dh, 14
   mov dl, 28
   mov bl, 0x0E
   mov si, Intro_line1
   call print_at
   mov dh, 17
   mov dl, 26
   mov bl, 0x0F
   mov si, start_msg
   call print_at
   mov ah, 0x00
   int 0x16
   mov ah, 0x01
   mov ch, 0x20
   int 0x10
   pop si
   pop dx
   pop bx
   pop ax
ret

exit_confirmation:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push dx
   push es
   cli
   mov byte [cs:honking_enabled], 0
   xor ax, ax
   mov es, ax
   mov ax, [timerisr]
   mov [es:8*4], ax
   mov ax, [timerisr+2]
   mov [es:8*4+2], ax
   mov ax, [oldisr]
   mov [es:9*4], ax
   mov ax, [oldisr+2]
   mov [es:9*4+2], ax
   sti
   call savepausearea
   mov bp, 12
   push bp
   mov bp, 22
   push bp
   mov bp, 0x0C
   push bp
   mov bp, exit_msg
   push bp
   call printstr
   wait_exit_input:
      mov ah, 0x00
      int 0x16
      cmp al, 'Y'
      je confirm_exit
      cmp al, 'y'
      je confirm_exit
      cmp al, 'N'
      je resume_game
      cmp al, 'n'
      je resume_game
      jmp wait_exit_input
   confirm_exit:
      pop es
      pop dx
      pop cx
      pop bx
      pop ax
      pop bp
      call gameover
   resume_game:
      call restorepausearea
      xor ax, ax
      mov es, ax
      cli
      mov word [es:9*4], kbisr
      mov [es:9*4+2], cs
      mov word [es:8*4], timer
      mov [es:8*4+2], cs
      sti
      mov byte [esc_flag], 0
      mov byte [honking_enabled], 1
      push 0xB800
      pop es
      mov di, (12 * 80 + 22) * 2
      mov ax, 0x08DB
      mov cx, 36
      rep stosw
      call restorepausearea
      pop es
      pop dx
      pop cx
      pop bx
      pop ax
      pop bp
      ret

savepausearea:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push si
   push di
   push es
   push ds
   mov ax, 0xB800
   mov ds, ax
   mov ax, cs
   mov es, ax
   mov si, (11 * 80) * 2
   mov di, pause_buffer
   mov bx, 3
   save_row:
      mov cx, 80
      rep movsw
      add si, 2
      dec bx
      jnz save_row
   pop ds
   pop es
   pop di
   pop si
   pop cx
   pop bx
   pop ax
   pop bp
ret

restorepausearea:
   push bp
   mov bp, sp
   push ax
   push bx
   push cx
   push si
   push di
   push es
   push ds
   mov ax, cs
   mov ds, ax
   mov ax, 0xB800
   mov es, ax
   mov si, pause_buffer
   mov di, (11 * 80) * 2
   mov bx, 3
   restore_row:
      mov cx, 80
      rep movsw
      add di, 2
      dec bx
      jnz restore_row
   pop ds
   pop es
   pop di
   pop si
   pop cx
   pop bx
   pop ax
   pop bp
ret

gameover:
   push ax
   push bx
   push dx
   push si
   push es
   mov byte [cs:honking_enabled], 0
   xor ax, ax
   mov es, ax
   cli
   mov ax, [timerisr]
   mov [es:8*4], ax
   mov ax, [timerisr+2]
   mov [es:8*4+2], ax
   mov ax, [oldisr]
   mov [es:9*4], ax
   mov ax, [oldisr+2]
   mov [es:9*4+2], ax
   sti
   mov dh, 10
   mov dl, 37
   mov bl, 0x04
   mov si, gameoverarray
   call print_at
   mov cx, 10
   delay_loop_go:
      call delay
      loop delay_loop_go
   call clrscr
   mov dh, 10
   mov dl, 37
   mov bl, 0x04
   mov si, gameoverarray
   call print_at
   mov dh, 7
   mov dl, 30
   mov bl, 0x0E
   mov si, coinheading
   call print_at
   xor ax, ax
   mov al, [totalcoins]
   push ax
   push word 7
   push word 54
   push word 0x0E
   call printnumbers
   mov dh, 5
   mov dl, 34
   mov bl, 0x0A
   mov si, scorearray
   call print_at
   xor ax, ax
   mov al, [distance]
   push ax
   push word 5
   push word 49
   push word 0x0A
   call printnumbers
   mov dh, 15
   mov dl, 27
   mov bl, 0x0F
   mov si, restart_msg
   call print_at
   mov ah, 0x01
   mov ch, 0x20
   int 0x10
   wait_for_restart_or_exit:
      mov ah, 0x00
      int 0x16
      cmp al, 'R'
      je restart_game
      cmp al, 'r'
      je restart_game
      cmp al, 'E'
      je exit_to_dos
      cmp al, 'e'
      je exit_to_dos
      jmp wait_for_restart_or_exit
   restart_game:
      call reset_game_state
      pop es
      pop si
      pop dx
      pop bx
      pop ax
      jmp restart_point
   exit_to_dos:
      mov word [quitgame], 1
      call clrscr
      pop es
      pop si
      pop dx
      pop bx
      pop ax
      mov ax, 0x4C00
      int 0x21
ret

reset_game_state:
   push ax
   push bx
   push cx
   push dx
   mov byte [distance], 0
   mov byte [totalcoins], 0
   mov word [collision], 0
   mov byte [esc_flag], 0
   mov byte [extended_key_flag], 0
   mov word [timer_ticks], 0
   mov word [distance_counter], 0
   mov word [car_counter], 0
   mov word [coin_counter], 0
   mov word [speed_delay], 6
   mov byte [honking_enabled], 0
   mov byte [current_level], 1
   mov byte [car_color_index], 0
   mov word [car_color], 0x05DB
   mov word [playerwheel1], 37
   mov word [playerwheel2], 43
   mov word [playerwheel3], 37
   mov word [playerwheel4], 43
   mov word [playerbody], 38
   mov word [playerstrip1], 39
   mov word [playerstrip2], 41
   mov word [playermirror1], 39
   mov word [playermirror2], 39
   mov word [playermirror3], 41
   mov ah, 00h
   int 1Ah
   mov [random_seed], dx
   pop dx
   pop cx
   pop bx
   pop ax
ret

timer:
   push ax
   push bx
   push cx
   push dx
   push si
   push di
   push es
   push ds
   inc word [cs:timer_ticks]
   mov ax, [cs:timer_ticks]
   xor ax, [cs:random_seed]
   mov [cs:random_seed], ax
   cmp byte [cs:esc_flag], 1
   jz timer_skip_game_logic
   cmp word [cs:collision], 1
   je timer_skip_game_logic
   mov ax, [cs:timer_ticks]
   mov dx, 0
   mov bx, 1
   div bx
   cmp dx, 0
   jne timer_skip_game_logic
   inc word [cs:distance_counter]
   cmp word [cs:distance_counter], 100
   jnz skip_distance_update
   mov word [cs:distance_counter], 0
   call update_distance
   skip_distance_update:
      inc word [cs:car_counter]
      cmp word [cs:car_counter], 20
      jnz skip_car_spawn
      mov word [cs:car_counter], 0
      call get_random_lane
      call obstacle_car
   skip_car_spawn:
      inc word [cs:coin_counter]
      cmp word [cs:coin_counter], 47
      jnz skip_coin_spawn
      mov word [cs:coin_counter], 0
      call get_random_lane
      call coin
   skip_coin_spawn:
      call clearCar
      call clearScoreboard
      call clearcoinscard
      call printscorebuffer
      call printcoinbuffer
      call scrolldown
      call player
      call storescorebuffer
      call storecoinbuffer
      call scoreboard
      call coinprinting
   timer_skip_game_logic:
      mov al, 0x20
      out 0x20, al
      pop ds
      pop es
      pop di
      pop si
      pop dx
      pop cx
      pop bx
      pop ax
      iret

infinite_loop:
   cmp byte [esc_flag], 1
   je handle_esc_in_main
   cmp word [collision], 1
   je exit_to_gameover
   hlt
   jmp infinite_loop

handle_esc_in_main:
   call exit_confirmation
   jmp infinite_loop

exit_to_gameover:
   call gameover
   cmp word [quitgame], 1
   jz terminate
   jmp infinite_loop

terminate:
   MOV CX, 256
   MOV DI, SP
   XOR AX, AX
   REP STOSW
   mov ax, 0x4C00
   int 0x21

start:
   call intro_screen
   mov cx, 100
   drain_loop:
      in al, 0x64
      test al, 1
      jz no_data
      in al, 0x60
      loop drain_loop
   no_data:
   mov ah, 00h
   int 1Ah
   mov [random_seed], dx
   mov word [timer_ticks], 0

   restart_point:
      push 0xB800
      pop es
      call background
      call lanes
      call footpaths
      call stones
      call trees
      call player
      call storecoinbuffer
      call coinprinting
      call storescorebuffer
      call scoreboard
      mov ah, 0x00
      int 0x16
      mov word [distance_counter], 0
      mov word [car_counter], 0
      mov word [coin_counter], 0
      xor ax, ax
      mov es, ax
      cli
      mov ax, [es:9*4]
      mov [oldisr], ax
      mov ax, [es:9*4+2]
      mov [oldisr+2], ax
      mov word [es:9*4], kbisr
      mov [es:9*4+2], cs
      xor ax, ax
      mov es, ax
      mov ax, [es:8*4]
      mov [timerisr], ax
      mov ax, [es:8*4+2]
      mov [timerisr+2], ax
      mov word [es:8*4], timer
      mov [es:8*4+2], cs
      push 0xB800
      pop es
      mov byte [honking_enabled], 1
      sti
      jmp infinite_loop