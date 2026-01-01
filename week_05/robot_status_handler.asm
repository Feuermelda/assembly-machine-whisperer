SECTION .data
msg_hot db "Overheated! Cooling down...", 0xA
msg_hot_len equ $ - msg_hot
msg_obst db "Path cleared!", 0xA
msg_obst_len equ $ - msg_obst
msg_bat db "Battery flag toggled!", 0xA
msg_bat_len equ $ - msg_bat
msg_pow db "Powering on...", 0xA
msg_pow_len equ $ - msg_pow


SECTION .text
global _start

_start:			; start with AL = 0b0001110
mov bl, 0x0E


.loop:
test bl, 0b00001000 	; check if overheated
jnz .overheated
test bl, 0b00000100	; check if obstacle ahead
jnz .obstacle
test bl, 0b00000010	; check if battery low
jnz .low_bat
test bl, 0b00000001 	; check if power on
jz .power_on
;test bl, bl		; check if all flags are cleared
jnz .done
jmp .loop

.power_on:
mov rax, 1
mov rdi, 1
mov rsi, msg_pow
mov rdx, msg_pow_len
syscall
or bl, 0b00000001
mov al, bl
jmp .loop


.low_bat:
mov rax, 1
mov rdi, 1
mov rsi, msg_bat
mov rdx, msg_bat_len
syscall
xor bl, 0b00000010 	; flip battery flag
mov al, bl
jmp .loop


.obstacle:
mov rax, 1
mov rdi, 1
mov rsi, msg_obst
mov rdx, msg_obst_len
syscall
and bl, 0b11111011
mov al, bl
jmp .loop


.overheated:
mov rax, 1
mov rdi, 1
mov rsi, msg_hot
mov rdx, msg_hot_len
syscall
and bl, 0b11110111 	; clear overheated flag
mov al, bl
jmp .loop



.done:			; Exit
mov rax, 60
xor rdi, rdi
syscall

