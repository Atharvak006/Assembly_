.section .rodata
	msg_main_print:
	.string "Enter two numbers: \t"
	
	msg_main_Scan:
	.string "%d%d"
	
	msg_main_print1:
	.string "iNo1: %d\n"
	
	msg_main_print2:
	.string "iNo2: %d\n"

.section .text
.globl	main
.type	main, @function

main:
	pushl	%ebp
	movl	%esp, %ebp

	subl	$16, %esp

	pushl	$msg_main_print
	call	printf
       	addl	$4, %esp
	
	leal	-4(%ebp), %eax
	leal	-8(%ebp), %edx
	pushl	%edx
	pushl	%eax
	pushl	$msg_main_Scan
	call	scanf
	addl	$12, %esp
	
	addl	$1, -4(%ebp)
	movl	-4(%ebp), %eax
	movl	%eax, -12(%ebp)
	movl	-8(%ebp), %edx
	movl	%edx, -16(%ebp)
	addl	$1, -8(%ebp)

	movl	-12(%ebp) , %eax
	pushl	%eax
	pushl	$msg_main_print1
	call 	printf
	addl	$8, %esp
	
	movl	-16(%ebp), %edx
	pushl	%edx
	pushl	$msg_main_print2
	call	printf
	addl	$8, %esp

	pushl	$0
	call	exit
