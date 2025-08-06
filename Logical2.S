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

    leal    -4(%ebp), %eax      
    leal    -8(%ebp), %edx     
    leal    -12(%ebp), %ebx    
    pushl   %ebx
    pushl   %edx
    pushl   %eax
    pushl   $msg_main_scanf
    call    scanf
    addl    $16, %esp

    movl    -4(%ebp), %eax      
    cmpl    $0, %eax            
    je      eval_iNo3            

    addl    $1, -8(%ebp)         
    movl    -8(%ebp), %eax       
    cmpl    $0, %eax             
    jne     set_true             

eval_iNo3:
    movl    -12(%ebp), %eax     
    cmpl    $0, %eax             
    jne     set_true_with_inc    

    addl    $1, -12(%ebp)        
    movl    $0, %eax            
    jmp     store_result

set_true_with_inc:
    addl    $1, -12(%ebp)        
    movl    $1, %eax            
    jmp     store_result

set_true:
    addl    $1, -12(%ebp)        
    movl    $1, %eax             

store_result:
    movl    %eax, -16(%ebp)     

    pushl   %eax
    pushl   $msg_main_result
    call    printf
    addl    $8, %esp

    pushl   $0
    call    exit

