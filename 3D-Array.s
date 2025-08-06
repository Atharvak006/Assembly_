.section .rodata

msg_input_dimensions:
    .string "Enter the value of planes, rows and columns: \t"

msg_fail:
    .string "Memory allocation failed"

msg_input_values:
    .string "Enter %d %d %d value: \t"

msg_result:
    .string "Entered elements are: \n"

msg_output_values:
    .string "%d %d %d value is \t %d\n"

fmt_string3:
    .string "%d %d %d"

fmt_string1:
    .string "%d"

.section .text
.globl main
.type main, @function

main:
    andl    $-16, %esp
    pushl   %ebp
    movl    %esp, %ebp
    subl    $32, %esp

    pushl   $msg_input_dimensions
    call    printf
    addl    $4, %esp

    leal    -4(%ebp), %eax
    leal    -8(%ebp), %ebx
    leal    -12(%ebp), %ecx
    pushl   %ecx
    pushl   %ebx
    pushl   %eax
    pushl   $fmt_string3
    call    scanf
    addl    $16, %esp

    movl    -4(%ebp), %eax
    movl    $4, %ebx
    mull    %ebx
    pushl   %eax
    call    malloc
    addl    $4, %esp
    movl    %eax, -16(%ebp)

    cmpl    $0, -16(%ebp)
    je     malloc_not_ok_3d
    movl    $0, -20(%ebp)
    jmp     for_plane_cond

for_plane:
    movl    -8(%ebp), %eax
    movl    $4, %ebx
    mull    %ebx
    pushl   %eax
    call    malloc
    addl    $4, %esp
    
    cmpl    $0, %eax
    je	    malloc_not_ok_3d
    movl    -16(%ebp), %ecx
    movl    -20(%ebp), %edx
    movl    %eax, (%ecx, %edx, 4)

    movl    $0, -24(%ebp)
    jmp     for_row_cond

	for_row:
	    movl    -12(%ebp), %eax
	    movl    $4, %ebx
	    mull    %ebx
	    pushl   %eax
	    call    malloc
	    addl    $4, %esp

	    cmpl    $0, %eax
	    je      malloc_not_ok_3d

	    movl    -16(%ebp), %ecx          # arr
	    movl    -20(%ebp), %edx          # i
	    movl    (%ecx, %edx, 4), %ebx    # arr[i]

	    movl    -24(%ebp), %edx          # j
	    movl    %eax, (%ebx, %edx, 4)    # arr[i][j] = malloc result

	    movl    $0, -28(%ebp)
	    jmp     for_col_cond

		for_col:
		    pushl   -28(%ebp)
		    pushl   -24(%ebp)
		    pushl   -20(%ebp)
		    pushl   $msg_input_values
		    call    printf
		    addl    $16, %esp

		    movl    -16(%ebp), %eax
		    movl    -20(%ebp), %ecx
		    movl    (%eax, %ecx, 4), %ebx
		    movl    -24(%ebp), %edx
		    movl    (%ebx, %edx, 4), %ecx
		    movl    -28(%ebp), %edx
		    leal    (%ecx, %edx, 4), %eax

		    pushl   %eax
		    pushl   $fmt_string1
		    call    scanf
		    addl    $8, %esp

		    addl    $1, -28(%ebp)
		    
		for_col_cond:
		    movl    -12(%ebp), %eax
		    cmpl    %eax, -28(%ebp)
		    jl      for_col

	    	   addl    $1, -24(%ebp)
	for_row_cond:
	    movl    -8(%ebp), %eax
	    cmpl    %eax, -24(%ebp)
	    jl      for_row

	    addl    $1, -20(%ebp)
for_plane_cond:
    movl    -4(%ebp), %eax
    cmpl    %eax, -20(%ebp)
    jl      for_plane

    pushl   $msg_result
    call    printf
    addl    $4, %esp

    movl    $0, -20(%ebp)
    jmp     out_plane_cond

out_plane:
    movl    $0, -24(%ebp)
    jmp     out_row_cond

	out_row:
	    movl    $0, -28(%ebp)
	    jmp     out_col_cond

		out_col:
		    movl    -16(%ebp), %eax
		    movl    -20(%ebp), %ecx
		    movl    (%eax, %ecx, 4), %ebx
		    movl    -24(%ebp), %edx
		    movl    (%ebx, %edx, 4), %ecx
		    movl    -28(%ebp), %edx
		    movl    (%ecx, %edx, 4), %eax

		    pushl   %eax
		    pushl   -28(%ebp)
		    pushl   -24(%ebp)
		    pushl   -20(%ebp)
		    pushl   $msg_output_values
		    call    printf
		    addl    $20, %esp

		    addl    $1, -28(%ebp)
		out_col_cond:
		    movl    -12(%ebp), %eax
		    cmpl    %eax, -28(%ebp)
		    jl      out_col

		    addl    $1, -24(%ebp)
	out_row_cond:
	    movl    -8(%ebp), %eax
	    cmpl    %eax, -24(%ebp)
	    jl      out_row

    addl    $1, -20(%ebp)
out_plane_cond:
    movl    -4(%ebp), %eax
    cmpl    %eax, -20(%ebp)
    jl      out_plane

    # Free memory
	movl	$0, -20(%ebp)       # i = 0

free_outer_loop:                     # for i in 0 to planes-1
	movl	-4(%ebp), %eax       # eax = planes
	cmpl	-20(%ebp), %eax
	jle	free_outer_done

	movl	-16(%ebp), %eax      # eax = arr
	movl	-20(%ebp), %ecx      # ecx = i
	movl	(%eax, %ecx, 4), %ebx # ebx = arr[i]
	movl	$0, -24(%ebp)        # j = 0

free_inner_loop:                     # for j in 0 to rows-1
	movl	-8(%ebp), %eax       # eax = rows
	cmpl	-24(%ebp), %eax
	jle	free_inner_done

	movl	-24(%ebp), %ecx      # ecx = j
	movl	(%ebx, %ecx, 4), %edx # edx = arr[i][j]
	pushl	%edx
	call	free
	addl	$4, %esp

	incl	-24(%ebp)
	jmp	free_inner_loop

free_inner_done:
	pushl	%ebx                 # free arr[i]
	call	free
	addl	$4, %esp

	incl	-20(%ebp)
	jmp	free_outer_loop

free_outer_done:
	movl	-16(%ebp), %eax      # free arr
	pushl	%eax
	call	free
	addl	$4, %esp

	pushl	$0
	call	exit


malloc_not_ok_3d:
    pushl   $msg_fail
    call    printf
    addl    $4, %esp
    call    exit



