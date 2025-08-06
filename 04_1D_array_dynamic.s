.section .rodata
msg_input_n:
	.string "Enter the value of n: \t"

msg_input_value:
	.string "Enter %d value: \t"

msg_result:
	.string "Entered elements are: \n"

msg_output_value:
	.string "%d value is : %d\n"

msg_fail:
	.string "Memory allocation failed\n"

fmt_int:
	.string "%d"

.section .text
.globl	main
.type main, @function

main:
	pushl	%ebp
	movl	%esp, %ebp

	subl	$12, %esp		

	pushl	$msg_input_n
	call	printf
	addl	$4, %esp

	leal	-4(%ebp), %eax
	pushl	%eax
	pushl	$fmt_int
	call	scanf
	addl	$8, %esp

	movl	-4(%ebp), %eax
	movl	$4, %ebx
	mull	%ebx
	pushl	%eax
	call	malloc
	addl	$4, %esp
	movl	%eax, -12(%ebp)		

	cmpl	$0, -12(%ebp)
	jne 	malloc_ok
	pushl	$msg_fail
	call	printf
	addl	$4, %esp
	call	exit

malloc_ok:
	movl	$0, -8(%ebp)

for1_loop:
	movl	-8(%ebp), %eax
	pushl	%eax
	pushl	$msg_input_value	
	call	printf
	addl	$8, %esp

	movl	-12(%ebp), %ecx
	movl	-8(%ebp), %eax
	leal	(%ecx,%eax,4), %edx
	pushl	%edx
	pushl	$fmt_int
	call	scanf
	addl	$8, %esp
		
	addl	$1, -8(%ebp)

for1_loop_condition:
	movl	-4(%ebp), %eax
	movl	-8(%ebp), %edx
	cmpl	%eax, %edx
	jl	for1_loop

	pushl	$msg_result
	call	printf
	addl	$4, %esp
	
	movl	$0, -8(%ebp)

for2_loop:
	movl	-8(%ebp), %eax
	movl	-12(%ebp), %ebx
	movl	(%ebx,%eax,4), %ecx
	pushl	%ecx
	pushl	%eax
	pushl	$msg_output_value
	call	printf
	addl	$12, %esp

	addl	$1, -8(%ebp)

for2_loop_condition:
	movl	-4(%ebp), %eax
	movl	-8(%ebp), %edx
	cmpl	%eax, %edx
	jl	for2_loop
	
	jmp	done	
done:
	movl	-12(%ebp), %eax
	pushl	%eax
	call	free
	addl	$4, %esp

	movl	$0, -12(%ebp)

	pushl	$0
	call	exit

