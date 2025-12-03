section .data
    SYS_WRITE equ 1
    SYS_EXIT equ 60
    STDOUT equ 1
    LF equ 10

section .text
    global _start

_start:
    pop rsi  ; argc
    pop rsi  ; program name
    pop rsi  ; arg 1

    xor rax, rax
_counting:
    cmp byte [rsi + rax], 0
    je _counting_done
    inc rax
    jmp _counting
_counting_done:
    
    ; convert single digit in rax to string
    mov rcx, rsp
    sub rsp, 20
    mov dl, LF
    dec rcx
    mov [rcx], dl

    mov rbx, 10

_formatting:
    xor rdx, rdx
    div rbx
    add rdx, '0'
    dec rcx
    mov [rcx], dl
    cmp rax, 0
    jne _formatting

    ;print it
    mov rax, SYS_WRITE
    mov rdi, STDOUT
    mov rsi, rcx
    mov rdx, rsp
    add rdx, 20
    sub rdx, rcx
    syscall

    add rsp, 20
          
    ; exit
    mov rax, SYS_EXIT
    xor rdi, rdi  ; exit code 0
    syscall