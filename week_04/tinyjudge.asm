SECTION .data
msg_ax db "AX is greater than BX!", 0xA
msg_ax_len equ $ - msg_ax

msg_bx db "BX is greater than AX!", 0xA
msg_bx_len equ $ - msg_bx

msg_eq db "AX and BX are equal!", 0xA
msg_eq_len equ $ - msg_eq

SECTION .text
global _start

_start:
mov rcx, 69
mov rdx, 69
cmp rax, rbx
jg .ax
jl .bx
je .eq

.ax:
mov rax, 1
mov rdi, 1
mov rsi, msg_ax
mov rdx, msg_ax_len
syscall
jmp .done

.bx:
mov rax, 1
mov rdi, 1
mov rsi, msg_bx
mov rdx, msg_bx_len
syscall
jmp .done

.eq:
mov rax, 1
mov rdi, 1
mov rsi, msg_eq
mov rdx, msg_eq_len
syscall

.done:
mov rax, 60
xor rdi, rdi
syscall
