section .data
msg1 db "First: ", 0xA
msg2 db "Second: ", 0xA
msg1_len equ $ - msg1
msg2_len equ $ - msg2

section .bss
num_buf resb 20		; enough to hold 64-bit number in ASCII

section .text
global _start

_start:
	CALL bless_the_stack

	; Print msg1
	MOV rax, 1
	MOV rdi, 1
	MOV rsi, msg1
	MOV rdx, msg1_len
	SYSCALL

	; Convert rbx to string and print
	MOV rdi, rbx	; rbx = 13
	MOV rsi, num_buf
	CALL int_to_ascii	; result in num_buf, length in rax

	MOV rdx, rax		; rax = length of converted string
	MOV rax, 1		; syscall: write
	MOV rdi, 1
	MOV rsi, num_buf
	SYSCALL

	; Print msg2
	MOV rax, 1
	MOV rdi, 1
	MOV rsi, msg2
	MOV rdx, msg2_len
	SYSCALL

	; Convert rax to string and print
	MOV rdi, rax		; rax = 42
	MOV rsi, num_buf
	CALL int_to_ascii

	MOV rdx, rax		; rax = length of converted string
	MOV rax, 1
	MOV rdi, 1
	MOV rsi, num_buf
	SYSCALL

	MOV rdi, rax
	MOV rax, 60
	SYSCALL

bless_the_stack:
; Push two values and pop into rbx and rax
		PUSH 42
		PUSH 13
		POP rbx
		POP rax
		RET

int_to_ascii:
; Converts unsigned int in RDI to ASCII at [RSI]
; Returns length in RAX
	; RSI = buffer pointer
	; RDI = number to convert
	MOV rcx, 0	; digit count

.convert_loop:
	XOR rdx, rdx	; clear remainder
	MOV rax, rdi
	MOV rbx, 10
	DIV rbx		; rax = rdi / 10, rdx = rdi % 10
	ADD rdx, '0'	; convert digit to ASCII
	DEC rsi
	MOV [rsi], dl
	INC rcx
	MOV rdi, rax
	TEST rax, rax
	JNZ .convert_loop

	; Set output start and return length
	MOV rax, rcx	; return value = length
	RET
