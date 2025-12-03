section .data
    SYS_WRITE equ 1
    SYS_EXIT equ 60
    STDOUT equ 1
    LF equ 10

    newline:  db LF

section .text
    global _start

_start:   
    pop rsi  ; argc
    pop rsi  ; program name
    pop rsi  ; arg 1

    xor rdx, rdx
_counting:
    cmp byte [rsi + rdx], 0
    je _counting_done
    inc rdx
    jmp _counting
_counting_done:
    
    ; convert single digit in rdx to string
    sub rsp, 2
    add rdx, '0'
    mov [rsp], dl
    mov al, LF
    mov [rsp + 1], al

    mov rax, SYS_WRITE
    mov rdi, STDOUT
    mov rsi, rsp
    mov rdx, 2
    syscall

    add rsp, 2
          
    ; exit
    mov rax, SYS_EXIT
    xor rdi, rdi  ; exit code 0
    syscall