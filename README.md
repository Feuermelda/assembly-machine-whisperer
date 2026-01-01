# Assembly: Machine Whisperer

A hands-on journey into x86_64 NASM assembly, with weekly exercises focused on learning how computers really work beneath the hood.

This repo includes `.asm` files from each completed lesson, grouped by week according to the official 12-week curriculum.

## Weekly Breakdown

- **Week 4 - The Flow of Control**
  - `first.asm`
  - `compare_and_jump.asm`
  - `tinyjudge.asm`
- **Week 5 - Logic Behind the Logic**
  - `robot_status_handler.asm`
- **Week 6 - The Stack Ritual**
  - `ritual.asm`
  - `bless.asm`
  - `solo.asm`

## Run Instructions

To assemble and run any `.asm` file using NASM + LD:

```bash
nasm - f elf64 filename.asm -o filename.o
ld filename.o -o filename
./filename
echo $? # If an exit code was set
```

## Concepts Practiced

- Control flow (`jmp`, `je`, `jne`)
- Comparision & conditionals
- Bitwise logic (`and`, `or`, `xor`)
- Stack operations (`push`, `pop`, `call`, `ret`)
- Custom exit codes
- Printing numbers via ASCII conversion

## Notes

Compiled files (`.o`, executables) are not included. Each program is designed for Linux systems using NASM syntax.