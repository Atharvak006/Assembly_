.section .rodata
msg_main_print1:
        .string "%d\n"

.section .text
.globl  main
.type main, @function

main:
        pushl   %ebp
        movl    %esp, %ebp

        subl    $4, %esp
	
	movl	$10, -4(%ebp)

        movl    -4(%ebp), %eax
        negl    %eax
        pushl   %eax
        pushl   $msg_main_print1
        call    printf
        addl    $8, %esp

	push	$0
	call	exit    

