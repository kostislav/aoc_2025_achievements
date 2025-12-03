section .data
    SYS_WRITE equ 1
    SYS_OPEN equ 2
    SYS_CLOSE equ 3
    SYS_LSEEK equ 8
    SYS_EXIT equ 60

    STDOUT equ 1
    READ_ONLY equ 0
    SEEK_END equ 2
    
    LF equ 10

section .text
    global _start

_start:
    pop rsi  ; argc
    pop rsi  ; program name
    pop rsi  ; arg 1

    mov rax, SYS_OPEN
    mov rdi, rsi
    mov rsi, READ_ONLY
    syscall
    mov r8, rax

    mov rax, SYS_LSEEK
    mov rdi, r8
    mov rsi, 0
    mov rdx, SEEK_END
    syscall
    mov r9, rax

    ; TODO seek back?

    mov rax, SYS_CLOSE
    mov rdi, r8
    syscall
    
    mov rax, r9
    call _print_number
    mov rax, r9
    call _print_number
            
    ; exit
    mov rax, SYS_EXIT
    xor rdi, rdi  ; exit code 0
    syscall


; convert number in rax to string and print it
_print_number:
    push rbp
    mov rbp, rsp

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

    mov rsp, rbp
    pop rbp
    ret