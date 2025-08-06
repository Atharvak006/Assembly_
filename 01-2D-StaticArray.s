.equ MAX, 10

.section .rodata

msg_input_rows_cols:
    .string "Enter the value of row and columns(< %d) : \t"

msg_input_scan1:
    .string "%d%d"

msg_print2:
    .string "Enter [%d][%d] value: \t"

msg_input_scan2:
    .string "%d"

msg_print3:
    .string "Entered elements are: \n"

msg_print4:
    .string "[%d][%d] value is: \t%d\n"

.section .text
.globl	main
.type	main,@function

main:
    pushl	%ebp
    movl	%esp, %ebp
    subl	$416, %esp     # 400 for matrix, rest for vars

    pushl	$MAX
    pushl	$msg_input_rows_cols
    call	printf
    addl	$8, %esp

    leal	-8(%ebp), %eax     # &col
    leal	-4(%ebp), %ebx     # &row
    pushl	%eax
    pushl	%ebx
    pushl	$msg_input_scan1
    call	scanf
    addl	$12, %esp

    movl	$0, -12(%ebp)      # i = 0
    jmp		label_for1_condition

label_for1:
    movl	$0, -16(%ebp)      # j = 0

	label_for2:
	    pushl	-16(%ebp)         # j
	    pushl	-12(%ebp)         # i
	    pushl	$msg_print2
	    call	printf
	    addl	$12, %esp

	    # calculate address of matrix[i][j]
	    movl	-12(%ebp), %eax       # i
	    movl	$40, %ebx
	    mull	%ebx                  # eax = i * 40
	    movl	%eax, %esi            # save i*40 in esi

	    movl	-16(%ebp), %eax       # j
	    movl	$4, %ebx
	    mull	%ebx                  # eax = j * 4
	    addl	%esi, %eax            # offset = i*40 + j*4

	    movl	$400, %ebx
	    subl	%eax, %ebx            # ebx = 400 - offset

	    leal	-20(%ebp, %ebx, 4), %eax  # eax = &matrix[i][j]

	    pushl	%eax
	    pushl	$msg_input_scan2
	    call	scanf
	    addl	$8, %esp

	    addl	$1, -16(%ebp)

	label_for2_condition:
	    movl	-8(%ebp), %eax
	    cmpl	%eax, -16(%ebp)
	    jl		label_for2

	    addl	$1, -12(%ebp)

label_for1_condition:
    movl	-4(%ebp), %eax
    cmpl	%eax, -12(%ebp)
    jl		label_for1

    pushl	$msg_print3
    call	printf
    addl	$4, %esp

    movl	$0, -12(%ebp)       # i = 0
    jmp	label_out1_cond

label_out1:
    movl	$0, -16(%ebp)       # j = 0

	label_out2:
	    # calculate address of matrix[i][j] to fetch value
	    movl	-12(%ebp), %eax
	    movl	$40, %ebx
	    mull	%ebx
	    movl	%eax, %esi

	    movl	-16(%ebp), %eax
	    movl	$4, %ebx
	    mull	%ebx
	    addl	%esi, %eax

	    movl	$400, %ebx
	    subl	%eax, %ebx

	    movl	-20(%ebp, %ebx, 4), %eax   # eax = matrix[i][j] value

	    pushl	%eax
	    pushl	-16(%ebp)
	    pushl	-12(%ebp)
	    pushl	$msg_print4
	    call	printf
	    addl	$16, %esp

	    addl	$1, -16(%ebp)

	label_out2_cond:
	    movl	-8(%ebp), %eax
	    cmpl	%eax, -16(%ebp)
	    jl		label_out2

	    addl	$1, -12(%ebp)

label_out1_cond:
    movl	-4(%ebp), %eax
    cmpl	%eax, -12(%ebp)
    jl		label_out1

    pushl	$0
    call	exit

