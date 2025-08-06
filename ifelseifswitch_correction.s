.section .rodata
msg_main_scan:
    .string "%d"
msg_main_print_add:
    .string "Addition"
msg_main_print_sub:
    .string "Subtraction"
msg_main_print_mul:
    .string "Multiplication"
msg_main_print_div:
    .string "Division"
msg_main_print_invalid:
    .string "Invalid Choice"

.section .text
.globl main
.type main, @function

main:
    pushl %ebp
    movl %esp, %ebp

    subl $4, %esp

    leal -4(%ebp), %eax
    pushl %eax
    pushl $msg_main_scan
    call scanf
    addl $8, %esp

    movl -4(%ebp), %eax
    cmpl $1, %eax
    jne label_if_sub
    pushl $msg_main_print_add
    call printf
    addl $4, %esp
    jmp label_out

label_if_sub:
    cmpl $2, %eax
    jne label_if_mul
    pushl $msg_main_print_sub
    call printf
    addl $4, %esp
    jmp label_out

label_if_mul:
    cmpl $3, %eax
    jne label_if_div
    pushl $msg_main_print_mul
    call printf
    addl $4, %esp
    jmp label_out

label_if_div:
    cmpl $4, %eax
    jne label_else
    pushl $msg_main_print_div
    call printf
    addl $4, %esp
    jmp label_out

label_else:
    pushl $msg_main_print_invalid
    call printf
    addl $4, %esp

label_out:
    pushl $0
    call exit

