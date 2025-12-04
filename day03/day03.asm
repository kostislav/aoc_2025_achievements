section .data
    SYS_WRITE equ 1
    SYS_OPEN equ 2
    SYS_CLOSE equ 3
    SYS_LSEEK equ 8
    SYS_MMAP equ 9
    SYS_EXIT equ 60

    STDOUT equ 1
    READ_ONLY equ 0
    SEEK_END equ 2
    PROT_READ equ 1
    MAP_PRIVATE equ 2
    
    LF equ 10

section .text
    global _start

_start:
    pop rsi  ; argc
    pop rsi  ; program name
    pop rsi  ; arg 1

    ; open file
    mov rax, SYS_OPEN
    mov rdi, rsi  ; path
    mov rsi, READ_ONLY
    syscall
    mov r11, rax
    ; r11 now contains the file handle

    ; get file size
    mov rax, SYS_LSEEK
    mov rdi, r11  ; fd
    mov rsi, 0  ; offset
    mov rdx, SEEK_END
    syscall
    mov r12, rax
    ; r12 now contains the file size

    ; map the file into memory
    mov rax, SYS_MMAP
    xor rdi, rdi  ; address (0 means the OS picks some)
    mov rsi, r12  ; length
    mov rdx, PROT_READ
    mov r10, MAP_PRIVATE
    mov r8, r11  ; fd
    xor r9, r9  ; offset
    syscall
    mov r13, rax  ; r12 now contains a pointer to the file data

    mov rax, SYS_CLOSE
    mov rdi, r11
    syscall

    ; print the whole file
    mov rax, SYS_WRITE
    mov rdi, STDOUT
    mov rsi, r13
    mov rdx, r12
    syscall
              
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