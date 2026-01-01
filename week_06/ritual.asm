section .text
global _start

_start:
	; Call our sacred function
	CALL summon_values
	
	; Exit using the return value from rax
	MOV rdi, rax	; exit code = result from function
	MOV rax, 60	; syscall: exit
	SYSCALL

; summon_values: creates 3 local variables, stores values, returns one
summon_values:
	PUSH rbp	; save caller's base pointer
	MOV rbp, rsp	; set our ritual base
	SUB rsp, 24	; resere 3x8 = 24 bytes for local variables
	
	; Store values into local variables:
	MOV QWORD [rbp - 8], 11		; var1
	MOV QWORD [rbp - 16], 22	; var2
	MOV QWORD [rbp - 24], 33	; var3

	; Load one value to return
	MOV rax, [rbp - 16]		; return var2 (value = 22)

	; Clean up the stack
	MOV rsp, rbp		; reset stack pointer
	POP rbp			; restore caller's base
	RET			; return to _start
