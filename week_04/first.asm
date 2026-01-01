section .data	; declares a section for static data - things that dont change, like strings
msg db 'Hello from Assembly!', 0xA ; msg - label, db - define byte (like string or char array), 0xA is newline character like \n
len equ $ - msg	; len will hold the length of our string, $ - current address, msg - start of the string, address now minus address at msg -> total number of bytes (length)

section .text	; holds all actual instructions (code)
global _start	; we tell the linker: this is the entry point (like main() in C), must be called _start when writing in Linux assembly directly - the OS will look for it

_start:		; a label marking where our program begins
; write (stdout=1, msg, len)
mov rax, 1	; syscall: write, set rax to 1, which is the syscall number for write, telling Linux 'hey, I want to write something'
mov rdi, 1	; file descriptor: stdout, set rdi to 1, which is the file descriptor for stdout (screen), if we set 2, it would go to stderr
mov rsi, msg	; pointer to message, set rsi to the address of the string (msg), this tells the OS what to print
mov rdx, len	; message length, set rdx to the length of the message, the OS now knows how many bytes to print
syscall		; magic instruction that tells the CPU: okay, I've filled in all the syscall arguments - now DO IT. Triggers the Linux kernel to execute syscall #1 with rdi, rsi, rdx - write with where, what and how much

; exit(0)
mov rax, 60	; syscall: exit, now preparing syscall 60, which means exit
xor rdi, rdi	; exit code 0, sets rdi to 0 which is our exit code (zero = clean exit), using xor rdi, rdi is faster and smaller than mov rdi, 0
; xor every bit of rdi with itself -> result will always be 0, smaller encoding (1byte shorter), faster on some CPUs (uses fewer microops), avoids loading a literal zero
syscall		; triggers syscall 60 -> exits the program

; nasm -f elf64 first.asm -o first.o		- nasm = assembler, -f elf64 = format is ELF 64-bit, which is the executable format used by Linux, first.asm = source file, -o first.o = output an object file (.o) - not a program yet
; ld first.o -o first				- ld = the linker, takes the .o file and connects it to the systems libraries (if needed), sets the entry point, and produces and executable binary, -o first = name the output file first
