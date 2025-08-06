.section .rodata
msg_main_print1:
	.string "Enter the values of rows and Columns: \t"

msg_main_scan1:
	.string "%d%d"

msg_main_puts:
	.string "Memory allocation FAILED"

msg_main_print2:
	.string "Enter [%d][%d] value: \t"
	
msg_main_scan2:
	.string "%d"

msg_main_print3:
	.string "Entered elements are: \n"

msg_main_print4:
	.string "[%d][%d] value is : \t%d\n"

.section .text
.globl	main
.type 	main, @function

main:
	pushl	%ebp
	movl	%esp, %ebp

	subl	$20, %esp
	
	pushl	$msg_main_print1
	call	printf
	addl	$4, %esp
	
	leal	-8(%ebp), %eax
	leal	-4(%ebp), %ebx
	pushl	%ebx
	pushl	%eax
	pushl	$msg_main_scan1
	call	scanf
	addl	$12, %esp

	movl	-4(%ebp), %eax
	movl	$4, %ebx
	mull	%ebx
	pushl	%eax
	call	malloc
	addl	$4, %esp
	movl	%eax, -12(%ebp)

	cmpl	$0, -12(%ebp)
	jne	malloc_ok
	jmp	malloc_not_ok

malloc_ok:
	movl	$0, -16(%ebp)	#icounter1 madhe 0 takla
	jmp	label_for1_condition

label_for1:
	movl	-8(%ebp), %eax
	movl	$4, %ebx
	mull	%ebx
	pushl	%eax
	call	malloc
	addl	$4, %esp

	movl	-12(%ebp), %ecx
	movl	-16(%ebp), %edx
	
	movl	%eax, (%ecx,%edx,4)
	
	cmpl	$0, (%ecx, %edx,4)
	je	malloc_not_ok
	movl	$0, -20(%ebp)
	jmp	label_for2_condition	
	
	label_for2:
		pushl	-16(%ebp)
		pushl	-20(%ebp)	
		pushl	$msg_main_print2
		call	printf
		addl	$12, %esp
		
		movl	-12(%ebp), %ebx  #pptr
		movl    -16(%ebp), %eax	 #i
		movl	(%ebx, %eax, 4), %edx
		
		movl	-20(%ebp), %ecx  #j
		leal	(%edx,%ecx,4), %eax

		pushl	%eax
		pushl	$msg_main_scan2
		call	scanf
		addl	$8, %esp
		
		addl	$1, -20(%ebp)

	label_for2_condition:
		movl	-8(%ebp), %ebx
		movl	-20(%ebp), %eax
		cmpl	%ebx, %eax
		jl	label_for2
		
		addl	$1, -16(%ebp)	

label_for1_condition:
	movl	-4(%ebp), %eax
	cmpl	%eax, -16(%ebp)
	jl	label_for1
	

	pushl	$msg_main_print3
	call	printf
	addl	$4, %esp
	
	movl	$0, -16(%ebp)
	jmp	label_out1_condition

label_out1:
	
	movl	$0, -20(%ebp)
	jmp	label_out2_condition

	label_out2:
		movl	-12(%ebp), %ecx
		movl	-16(%ebp), %eax
		movl	(%ecx, %eax,4), %ebx
	
		movl	-20(%ebp), %edx
		movl	(%ebx, %edx, 4), %eax
		
		pushl	%eax
		pushl	-20(%ebp)
		pushl	-16(%ebp)
		pushl	$msg_main_print4
		call	printf
		addl	$16, %esp
		
		addl	$1, -20(%ebp)

	label_out2_condition:
		movl	-8(%ebp), %ecx
		movl	-20(%ebp), %eax
		cmpl	%ecx, %eax
		jl	label_out2
		
		addl	$1,-16(%ebp)

label_out1_condition:

	movl	-4(%ebp), %ebx
	cmpl	%ebx, -16(%ebp)
	jl	label_out1
	
	movl	$0,-16(%ebp)
	jmp	free_loop_condition

free_loop:
	movl	-12(%ebp), %eax
	movl	-16(%ebp), %ecx
	movl	(%eax, %ecx, 4), %ebx
	pushl	%ebx
	call	free
	addl	$4, %esp
	addl	$1, -16(%ebp)
	jmp	free2

free_loop_condition:
	movl	-4(%ebp), %eax
	cmpl	%eax, -16(%ebp)
	jl	free_loop
		
free2:
	movl	-12(%ebp), %eax
	pushl	%eax
	call	free
	addl	$4, %esp
	pushl	$0
	call	exit

malloc_not_ok:
	pushl	$msg_main_puts
	call	puts
	addl	$4, %esp
	pushl	$0
	call	exit

