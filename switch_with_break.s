.section .rodata
msg_main_print1:
    .string "Enter the choice: \t"
msg_main_scanf:
    .string "%d"
msg_main_addition:
    .string "Addition"
msg_main_subtraction:
    .string "Subtraction"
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

    leal    -4(%ebp), %eax    # Address of 'choice'
    pushl   %eax
    pushl   $msg_main_scanf
    call    scanf
    addl    $8, %esp

    movl    -4(%ebp), %eax   
    cmpl    $1, %eax
    je      case_add

    cmpl    $2, %eax
    je      case_sub

    cmpl    $3, %eax
    je      case_mult

    cmpl    $4, %eax
    je      case_div

    jmp     case_default      

case_add:
    pushl   $msg_main_addition
    call    printf
    addl    $4, %esp
    jmp     end_switch     

case_sub:
    pushl   $msg_main_subtraction
    call    printf
    addl    $4, %esp
    jmp     end_switch       
    
case_mult:
    pushl   $msg_main_mult
    call    printf
    addl    $4, %esp
    jmp     end_switch       

case_div:
    pushl   $msg_main_div
    call    printf
    addl    $4, %esp
    jmp     end_switch  

case_default:
    pushl   $msg_main_invalid
    call    printf
    addl    $4, %esp

end_switch:
    pushl   $0
    call    exit

