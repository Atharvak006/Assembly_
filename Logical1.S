.section .rodata
msg_main_print:
    .string "Enter the numbers: \n"

msg_main_scanf:
    .string "%d%d%d"

msg_main_result:
    .string "The answer is: %d\n"

.section .text
.globl main
.type main, @function

main:
    pushl   %ebp
    movl    %esp, %ebp

    subl    $16, %esp         

    pushl   $msg_main_print
    call    printf
    addl    $4, %esp
    leal    -4(%ebp), %eax      # iNo1
    leal    -8(%ebp), %edx      # iNo2
    leal    -12(%ebp), %ebx     # iNo3

    pushl   %ebx
    pushl   %edx
    pushl   %eax
    pushl   $msg_main_scanf
    call    scanf
    addl    $16, %esp

    movl    -4(%ebp), %eax
    cmpl    $0, %eax
    je      label_second_and

    addl    $1, -8(%ebp)
    movl    -8(%ebp), %eax
    cmpl    $0, %eax
    je      label_second_and

    movl    $1, %eax

label_second_and:
    cmpl    $0, %eax
    je      label_result

    # ++iNo3
    addl    $1, -12(%ebp)
    movl    -12(%ebp), %eax
    cmpl    $0, %eax
    je      label_result

    # All true
    movl    $1, %eax

label_result:
    movl    %eax, -16(%ebp)    
    pushl   %eax
    pushl   $msg_main_result
    call    printf
    addl    $8, %esp

    pushl   $0
    call    exit

