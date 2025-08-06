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

    leal    -4(%ebp), %eax       # iNo1
    leal    -8(%ebp), %edx       # iNo2
    leal    -12(%ebp), %ebx      # iNo3

    pushl   %ebx
    pushl   %edx
    pushl   %eax
    pushl   $msg_main_scanf
    call    scanf
    addl    $16, %esp

    # Evaluate iNo1 < iNo2
    movl    -4(%ebp), %eax       # eax = iNo1
    movl    -8(%ebp), %edx       # edx = iNo2
    cmpl    %edx, %eax
    jl      label_less_than_true
    movl    $0, %eax             # result = 0 (false)
    jmp     label_not_equal

label_less_than_true:
    movl    $1, %eax             # result = 1 (true)

label_not_equal:
    movl    -12(%ebp), %edx      # edx = iNo3
    cmpl    %edx, %eax
    jne     label_not_equal_true
    movl    $0, %eax             # final result = 0
    jmp     label_result

label_not_equal_true:
    movl    $1, %eax             # final result = 1

label_result:
    movl    %eax, -16(%ebp)      # store in iAns
    pushl   %eax
    pushl   $msg_main_result
    call    printf
    addl    $8, %esp

    pushl   $0
    call    exit

