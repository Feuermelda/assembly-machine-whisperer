section .data
str1 db "One", 0xA
str1_len equ $ - str1

str2 db "Two", 0xA
str2_len equ $ - str2

section .text
global _start

_start:
	PUSH 17
	PUSH 99
	PUSH str1
	PUSH str2

	POP rsi
	POP rbx

	MOV rdx, str2_len
	MOV rax, 1
	MOV rdi, 1
	SYSCALL

	MOV rsi, rbx
	MOV rdx, str1_len
	MOV rax, 1
	MOV rdi, 1
	SYSCALL

	POP rdx
	POP rcx

	MOV rdi, rcx
	MOV rax, 60
	SYSCALL
