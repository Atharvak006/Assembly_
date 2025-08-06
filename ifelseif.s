.section .rodata
msg_prompt:
    .string "Enter the number : "
msg_scan:
    .string "%d"
msg_less:
    .string "No is less than 2\n"
msg_greater:
    .string "No is greater than 2\n"
msg_equal:
    .string "No is 2\n"

.section .text
.globl main
.type main, @function

main:
    pushl   %ebp
    movl    %esp, %ebp

    subl    $4, %esp                 

    pushl   $msg_prompt
    call    printf
    addl    $4, %esp

    leal    -4(%ebp), %eax         
    pushl   %eax
    pushl   $msg_scan
    call    scanf
    addl    $8, %esp

    movl    -4(%ebp), %eax          
    cmpl    $2, %eax                 
    jl      less_than               

    jg      greater_than   

equal_to:
    pushl   $msg_equal
    call    printf
    addl    $4, %esp
    jmp     end

less_than:
    pushl   $msg_less
    call    printf
    addl    $4, %esp
    jmp     end

greater_than:
    pushl   $msg_greater
    call    printf
    addl    $4, %esp

end:
    movl    $0, %eax
    leave
    ret
