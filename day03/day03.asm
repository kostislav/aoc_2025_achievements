    global    _start

    section   .data
newline:  db 10

    section   .text
_start:   
    xor rdx, rdx
    pop rsi  ; argc
    pop rsi  ; program name
    pop rsi  ; arg 1

_counting:
    cmp byte [rsi + rdx], 0
    je _counting_done
    inc rdx
    jmp _counting
_counting_done:

    ; print the argument
    mov rax, 1  ; write(2)
    mov rdi, 1  ; fd=1 -> stdout
    ; rsi already contains string pointer
    ; rdx already contains count
    syscall

    ; print newline
    mov rax, 1  ; write(2)
    mov rdi, 1  ; fd=1 -> stdout
    mov rsi, newline
    mov rdx, 1
    syscall
          
    ; exit
    mov rax, 60  ; exit(2)
    xor rdi, rdi  ; exit code 0
    syscall