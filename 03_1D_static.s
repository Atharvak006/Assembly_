.section .rodata
msg_main_print1:
    .string "Enter value of n ( < %d ): \t"

fmt_string:
    .string "%d"

for_loop_printf:
    .string "Enter %d value: \t"

msg_main_print2:
    .string "Entered elements are : \n"

msg_output_value:
    .string "%d value is : \t %d\n"

.section .text
.globl main
.type main, @function

main:
    pushl   %ebp
    movl    %esp, %ebp

    subl    $212, %esp          

    pushl   $50
    pushl   $msg_main_print1
    call    printf
    addl    $8, %esp

    leal    -4(%ebp), %eax     
    pushl   %eax
    pushl   $fmt_string
    call    scanf
    addl    $8, %esp

    movl    $0, -8(%ebp)       
    jmp     label_for1_condition

label_for1:
    movl    -8(%ebp), %eax      
    pushl   %eax
    pushl   $for_loop_printf
    call    printf
    addl    $8, %esp

    movl    -8(%ebp), %eax
    movl    %eax, %ecx
    leal    -212(%ebp, %ecx, 4), %edx
    pushl   %edx
    pushl   $fmt_string
    call    scanf
    addl    $8, %esp

    movl    -8(%ebp), %eax
    addl    $1, %eax
    movl    %eax, -8(%ebp)

label_for1_condition:
    movl    -8(%ebp), %eax
    movl    -4(%ebp), %edx
    cmpl    %edx, %eax
    jl      label_for1

    pushl   $msg_main_print2
    call    printf
    addl    $4, %esp

    movl    $0, -8(%ebp)       
    jmp     label_for2_condition

label_for2:
    movl    -8(%ebp), %eax
    movl    %eax, %ecx
    movl    -212(%ebp, %ecx,4), %edx

    pushl   %edx
    pushl   %eax
    pushl   $msg_output_value
    call    printf
    addl    $12, %esp

    movl    -8(%ebp), %eax
    addl    $1, %eax
    movl    %eax, -8(%ebp)

label_for2_condition:
    movl    -8(%ebp), %eax
    movl    -4(%ebp), %edx
    cmpl    %edx, %eax
    jl      label_for2

done:
    pushl   $0
    call    exit

