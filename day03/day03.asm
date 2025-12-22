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
    PART_1 db 'part1: '
    PART_2 db 'part2: '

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
    mov r12, rax
    ; r12 now contains the file handle

    ; get file size
    mov rax, SYS_LSEEK
    mov rdi, r12  ; fd
    mov rsi, 0  ; offset
    mov rdx, SEEK_END
    syscall
    mov r13, rax
    ; r13 now contains the file size

    ; map the file into memory
    mov rax, SYS_MMAP
    xor rdi, rdi  ; address (0 means the OS picks some)
    mov rsi, r13  ; length
    mov rdx, PROT_READ
    mov r10, MAP_PRIVATE
    mov r8, r12  ; fd
    xor r9, r9  ; offset
    syscall
    mov r14, rax  ; r14 now contains a pointer to the file data

    ; close the file descriptor - mmap doesn't need it anymore
    mov rax, SYS_CLOSE
    mov rdi, r12
    syscall

    mov rax, SYS_WRITE
    mov rdi, STDOUT
    mov rsi, PART_1
    mov rdx, 7
    syscall

    push r14
    push r13
    mov r11, 2
    call _solve
    pop r13
    pop r14

    mov rax, SYS_WRITE
    mov rdi, STDOUT
    mov rsi, PART_2
    mov rdx, 7
    syscall

    mov r11, 12
    call _solve

    ; exit
    mov rax, SYS_EXIT
    xor rdi, rdi  ; exit code 0
    syscall


_solve:
    ; args:
    ; r14 start of file
    ; r13 file size
    ; r11 number of digits

    xor r12, r12  ; r12 will hold the result
    mov r15, r14
    add r15, r13  ; r15 is a pointer to the end of the file

_process_line:
    mov rcx, r14  ; rcx will eventually hold the pointer to the end of the line

_find_line_length:
    cmp byte [rcx], LF
    je _line_length_found
    inc rcx
    jmp _find_line_length
_line_length_found:
    xor rax, rax  ; rax will hold the total for this line
    mov rsi, r14  ; rsi will hold the start of the remaining line

    xor r8, r8  ; r8 will hold the digit counter
    mov r10, rcx
    inc r10
    sub r10, r11  ; r10 points to after the last digit that should be considered for the current iteration

_find_digit:

    mov bl, '0' - 1
    mov r9, rsi  ; r9 points to the currently evaluated digit

_find_largest:
    cmp [r9], bl
    jle _not_greater
    mov bl, [r9]  ; the evaluated digit is greater than the previous max
    mov rsi, r9
    inc rsi
_not_greater:

    inc r9
    cmp r9, r10
    jl _find_largest

    mov rdx, 10
    mul rdx
    sub rbx, '0'
    add rax, rbx

    inc r8
    inc r10
    cmp r8, r11
    jne _find_digit

    add r12, rax

    mov r14, rcx
    inc r14  ; skip the LF
    cmp r14, r15
    jne _process_line

    mov rax, r12
    call _print_number
    
    ret


; convert number in rax to string and print it
_print_number:
    push rbp
    mov rbp, rsp
    push rax
    push rcx
    push rdx
    push rdi
    push rsi
    push r11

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

    pop r11
    pop rsi
    pop rdi
    pop rdx
    pop rcx
    pop rax
    mov rsp, rbp
    pop rbp
    ret