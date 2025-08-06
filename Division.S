.section .rodata
	msg_main_print:
	.string "Enter the numbers : "
	
	msg_main_scan:
	.string "%d%d"
	
	msg_main_print_result1:
	.string	"Quotient: %d"

	msg_main_print_result2:
	.string "Remainder: %d"
	

.section .text
.globl	main
.type 	main, @function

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
	pushl	$msg_main_scan
	call	scanf
	addl	$12, %esp
	
	
	movl	-4(%ebp), %eax
	movl	-8(%ebp), %ecx
	xorl	%edx, %edx
	divl	%ecx
	movl	%eax, -12(%ebp)
	movl	$edx, -16(%ebp)

	movl	-12(%ebp), %eax	
	pushl	%eax
	pushl	$msg_main_print_result1
	call	printf
	addl	$8, %esp
	
	movl	-16(%ebp), %edx
	pushl	%edx
	pushl	$msg_main_print_result2
	call	printf
	addl	$8, %esp

	pushl	$0
	call	exit 	
