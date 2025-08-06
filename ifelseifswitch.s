.section .rodata
msg_main_print1:
    .string "Enter the choice: \t"
msg_main_scanf:
    .string "%d"
msg_main_addition:
    .string "Addition"
msg_main_subtraction:
    .string "substraction"
msg_main_mult:
    .string "Multiplication"
msg_main_div:
    .string "Division"
msg_main_invalid:
    .string "Invalid"

.section .text
.globl  main
.type main, @function

main:
    pushl   %ebp
    movl    %esp, %ebp

    subl    $4, %esp
    pushl   $msg_main_print1
    call    printf
    addl    $4, %esp

    leal    -4(%ebp), %eax
    pushl   %eax
    pushl   $msg_main_scanf
    call    scanf
    addl    $8, %esp

    movl    -4(%ebp), %eax
    cmpl    $1, %eax
    je      is_add

    cmpl    $2, %eax
    je      is_sub

    cmpl    $3, %eax    
    je      is_mult

    cmpl    $4, %eax
    je      is_div

    jmp     is_invalid

is_add:
    pushl   $msg_main_addition
    call    printf
    addl    $4, %esp

is_sub:
    pushl   $msg_main_subtraction
    call    printf
    addl    $4, %esp

is_mult:
    pushl   $msg_main_mult
    call    printf
    addl    $4, %esp

is_div:
    pushl   $msg_main_div
    call    printf
    addl    $4, %esp

is_invalid:
    pushl   $msg_main_invalid
    call    printf
    addl    $4, %esp


    pushl   $0
    call    exit
