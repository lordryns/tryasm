section .data
    prompt db "Enter name: "

section .bss
    res resb 32

section .text

global _start 

_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, prompt
    mov rdx, 12

    syscall

    mov rax, 0
    mov rdi, 0
    mov rsi, res 
    mov rdx, 10

    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, res
    mov rdx, 10
    
    syscall

    mov rax, 60
    mov rdi, 1

    syscall
