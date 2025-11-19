.globl _start

# this will calculate 2^3
# you can modify %rbx and %rcx to calculate another exponential

.section .text
_start: 
    # %rbx will hold the base
    movq $3, %rbx

    # %rcx will hold the current exponent count
    movq $4, %rcx

    # store the accumulated value in %rax
    movq $1, %rax

mainloop:
    # adding zero will allow us to use the flags to
    # determine if %rcx has zero to begin with
    addq $0, %rcx

    # if the exponent is zero, we are done
    jz complete

    # otherwise, multiply the accumulated value by our base
    mulq %rbx

    # decrease the counter
    decq %rcx

    # go back to the beginning of the loop and try again
    jmp mainloop

complete:
    # move the accumulated value to %rdi so we can return it
    movq %rax, %rdi

    # call the "exit" system call
    movq $60, %rax
    syscall