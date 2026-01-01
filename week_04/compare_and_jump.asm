; compare_and_jump.asm - NASM x86_64 (64-bit)

SECTION .data
	msg_hi	db "The number is high!", 0xA
	msg_hi_len equ $ - msg_hi

	msg_lo	db "The number is low!", 0xA
	msg_lo_len equ $ - msg_lo

SECTION .text
	global _start

_start:
	mov rax, 42	; our pretend number
	cmp rax, 50	; compare to threshold
	jg .high	; jump if greater than (signed)

.low:
	mov rax, 1	; syscall: write
	mov rdi, 1	; file descriptor: stdout
	mov rsi, msg_lo	; message address
	mov rdx, msg_lo_len	; message length
	syscall
	jmp .done

.high:
	mov rax, 1
	mov rdi, 1
	mov rsi, msg_hi
	mov rdx, msg_hi_len
	syscall

.done:
	mov rax, 60	; syscall: exit
	xor rdi, rdi	; exit code 0
	syscall
