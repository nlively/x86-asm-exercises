.globl _start
.section .text

_start:
    movq $7, %rdi
    movq %rdi, %rax
    addq %rdi, %rax
    mulq %rdi
    movq $2, %rdi
    addq %rdi, %rax
    mulq %rdi
    movq %rax, %rdi

    # set the exit syscall number
    movq $60, %rax

    # perform the syscall
    syscall