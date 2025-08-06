.section .rodata
msg_main_print1:
    .string "Enter number 1: \n"
msg_main_print2:
    .string "Enter number 2: \n"
msg_main_scan:
    .string "%d"
msg_main_result:
    .string "%d\n"

.section .text
.globl main
.type main, @function

main:
    pushl   %ebp
    movl    %esp, %ebp
    subl    $16, %esp             

    pushl   $msg_main_print1
    call    printf
    addl    $4, %esp

    leal    -4(%ebp), %eax
    pushl   %eax
    pushl   $msg_main_scan
    call    scanf
    addl    $8, %esp

    pushl   $msg_main_print2
    call    printf
    addl    $4, %esp

    leal    -8(%ebp), %eax
    pushl   %eax
    pushl   $msg_main_scan
    call    scanf
    addl    $8, %esp

    movl    -4(%ebp), %eax        
    movl    %eax, -12(%ebp)       
    subl    $1, -4(%ebp)       

    movl    -12(%ebp), %eax
    pushl   %eax
    pushl   $msg_main_result
    call    printf
    addl    $8, %esp

    subl    $1, -8(%ebp)         
    movl    -8(%ebp), %eax       
    movl    %eax, -16(%ebp)   

    movl    -16(%ebp), %eax
    pushl   %eax
    pushl   $msg_main_result
    call    printf
    addl    $8, %esp

    pushl   $0
    call    exit
