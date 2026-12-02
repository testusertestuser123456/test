_start:
    ; パス "/tmp/sc_hello.txt" をスタックに構築 → rdi
    xor rax, rax
    mov rax, 0x74               ; 't' + 終端null
    push rax
    mov rax, 0x78742e6f6c6c6568 ; "hello.tx"
    push rax
    mov rax, 0x5f63732f706d742f ; "/tmp/sc_"
    push rax
    mov rdi, rsp

    mov rsi, 0x241   ; O_WRONLY|O_CREAT|O_TRUNC
    mov rdx, 0x1a4   ; 0644
    mov rax, 2       ; open
    syscall
    mov rdi, rax     ; fd

    xor rax, rax
    push rax
    mov rax, 0x0a6f6c6c6568  ; "hello\n"
    push rax
    mov rsi, rsp
    mov rdx, 6
    mov rax, 1       ; write
    syscall

    mov rax, 3       ; close
    syscall
    xor rdi, rdi
    mov rax, 60      ; exit
    syscall
