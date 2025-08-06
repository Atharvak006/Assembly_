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

    # printf(msg_input_dimensions)
    movl    $msg_input_dimensions, (%esp)
    call    printf

    # scanf("%d %d %d", &planes, &rows, &cols)
    leal    -4(%ebp), %eax            # &planes
    leal    -8(%ebp), %ebx            # &rows
    leal    -12(%ebp), %ecx           # &cols
    movl    %ecx, 8(%esp)
    movl    %ebx, 4(%esp)
    movl    %eax, (%esp)
    movl    $fmt_string3, (%esp)
    call    scanf

    # malloc for planes
    movl    -4(%ebp), %eax
    movl    $4, %ebx
    mull    %ebx
    movl    %eax, (%esp)
    call    malloc
    movl    %eax, -16(%ebp)

    cmpl    $0, -16(%ebp)
    je      malloc_not_ok_3d

    movl    $0, -20(%ebp)
    jmp     for_plane_cond

for_plane:
    movl    -8(%ebp), %eax
    movl    $4, %ebx
    mull    %ebx
    movl    %eax, (%esp)
    call    malloc

    cmpl    $0, %eax
    je      malloc_not_ok_3d

    movl    -16(%ebp), %ecx
    movl    -20(%ebp), %edx
    movl    %eax, (%ecx, %edx, 4)

    movl    $0, -24(%ebp)
    jmp     for_row_cond

for_row:
    movl    -12(%ebp), %eax
    movl    $4, %ebx
    mull    %ebx
    movl    %eax, (%esp)
    call    malloc

    cmpl    $0, %eax
    je      malloc_not_ok_3d

    movl    -16(%ebp), %ecx
    movl    -20(%ebp), %edx
    movl    (%ecx, %edx, 4), %ebx

    movl    -24(%ebp), %edx
    movl    %eax, (%ebx, %edx, 4)

    movl    $0, -28(%ebp)
    jmp     for_col_cond

for_col:
    movl    -28(%ebp), %eax
    movl    %eax, 12(%esp)
    movl    -24(%ebp), %eax
    movl    %eax, 8(%esp)
    movl    -20(%ebp), %eax
    movl    %eax, 4(%esp)
    movl    $msg_input_values, (%esp)
    call    printf

    movl    -16(%ebp), %eax
    movl    -20(%ebp), %ecx
    movl    (%eax, %ecx, 4), %ebx
    movl    -24(%ebp), %edx
    movl    (%ebx, %edx, 4), %ecx
    movl    -28(%ebp), %edx
    leal    (%ecx, %edx, 4), %eax

    movl    %eax, 4(%esp)
    movl    $fmt_string1, (%esp)
    call    scanf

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

    movl    $msg_result, (%esp)
    call    printf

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

    movl    %eax, 16(%esp)
    movl    -28(%ebp), %eax
    movl    %eax, 12(%esp)
    movl    -24(%ebp), %eax
    movl    %eax, 8(%esp)
    movl    -20(%ebp), %eax
    movl    %eax, 4(%esp)
    movl    $msg_output_values, (%esp)
    call    printf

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
    movl    $0, -20(%ebp)

free_outer_loop:
    movl    -4(%ebp), %eax
    cmpl    -20(%ebp), %eax
    jle     free_outer_done

    movl    -16(%ebp), %eax
    movl    -20(%ebp), %ecx
    movl    (%eax, %ecx, 4), %ebx
    movl    $0, -24(%ebp)

free_inner_loop:
    movl    -8(%ebp), %eax
    cmpl    -24(%ebp), %eax
    jle     free_inner_done

    movl    -24(%ebp), %ecx
    movl    (%ebx, %ecx, 4), %edx
    movl    %edx, (%esp)
    call    free

    incl    -24(%ebp)
    jmp     free_inner_loop

free_inner_done:
    movl    %ebx, (%esp)
    call    free

    incl    -20(%ebp)
    jmp     free_outer_loop

free_outer_done:
    movl    -16(%ebp), %eax
    movl    %eax, (%esp)
    call    free

    movl    $0, (%esp)
    call    exit

malloc_not_ok_3d:
    movl    $msg_fail, (%esp)
    call    printf
    call    exit

