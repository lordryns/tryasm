; when i initially wrote this script
; i assumed it was working but turns out 
; it just looks like it works, but it was basically just operating on ductape and denial 
section .data
    prompt db "Enter name: "
    res db "" ; apparently this section is only for static data and so this was a terrible mistake

section .text

global _start 

_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, prompt
    mov rdx, 12

    syscall

    mov rax, 0
    mov rdi, 1 ; reading from stdout instead of stdin so just grabbing whatever was on the screen (best explanation i have anyway)
    mov rsi, res ; trying to write to static data (also a bad idea) 
    mov rdx, 10

    syscall

    mov rax, 1
    mov rdi, 0
    mov rsi, res
    mov rdx, 10
    
    syscall

    mov rax, 60
    mov rdi, 1

    syscall
