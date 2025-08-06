.section .rodata
fmt1:
    .string "arr = %10d \t *arr = %-10d \t &arr = %-10d\n"
fmt2:
    .string "p = %-10d \t **p = %-10d \t *p = %-10d\n"
fmt3:
    .string "ptr = %-10d \t *ptr = %-10d \t **ptr = %-10d\n"
fmt4:
    .string "ptr - p = %d \t *ptr - arr = %d \t **ptr = %d\n"

.section .text
.globl main
.type main, @function

main:
    andl $-16, %esp              # Align stack
    pushl %ebp
    movl %esp, %ebp
    subl $64, %esp               # Space for locals + printf args

    # Initialize integers
    movl $10, -4(%ebp)
    movl $20, -8(%ebp)
    movl $30, -12(%ebp)
    movl $40, -16(%ebp)
    movl $50, -20(%ebp)

    # p[i] = &a[i]
    leal -4(%ebp), %eax
    movl %eax, -24(%ebp)
    addl $4, %eax
    movl %eax, -28(%ebp)
    addl $4, %eax
    movl %eax, -32(%ebp)
    addl $4, %eax
    movl %eax, -36(%ebp)
    addl $4, %eax
    movl %eax, -40(%ebp)

    # ptr = &p
    leal -24(%ebp), %eax
    movl %eax, -44(%ebp)

    #### ---- printf fmt1 ----
    leal -20(%ebp), %eax          # &arr
    movl %eax, 12(%esp)
    movl -20(%ebp), %eax          # *arr
    movl %eax, 8(%esp)
    leal -20(%ebp), %eax          # arr
    movl %eax, 4(%esp)
    movl $fmt1, 0(%esp)
    call printf

    #### ---- printf fmt2 ----
    leal -24(%ebp), %eax
    movl (%eax), %ecx             # *p
    movl %ecx, 12(%esp)
    movl (%ecx), %ecx             # **p
    movl %ecx, 8(%esp)
    movl %eax, 4(%esp)            # p
    movl $fmt2, 0(%esp)
    call printf

    #### ---- printf fmt3 ----
    movl -44(%ebp), %eax
    movl (%eax), %ecx             # *ptr
    movl %ecx, 12(%esp)
    movl (%ecx), %ecx             # **ptr
    movl %ecx, 8(%esp)
    movl %eax, 4(%esp)            # ptr
    movl $fmt3, 0(%esp)
    call printf

    #### ---- ptr++ ----
    movl -44(%ebp), %eax
    addl $4, %eax
    movl %eax, -44(%ebp)

    #### ---- printf fmt4 (1) ----
    movl -44(%ebp), %eax
    subl $-24, %eax
    movl %eax, %ebx
    movl $4, %ecx
    xorl %edx, %edx
    divl %ecx
    movl %eax, %ebx               # ptr - p

    movl -44(%ebp), %eax
    movl (%eax), %ecx             # *ptr
    subl $-20, %ecx
    movl $4, %eax
    xorl %edx, %edx
    divl %eax
    movl %eax, %ecx               # *ptr - arr

    movl -44(%ebp), %eax
    movl (%eax), %edx             # *ptr
    movl (%edx), %edx             # **ptr

    movl %edx, 12(%esp)
    movl %ecx, 8(%esp)
    movl %ebx, 4(%esp)
    movl $fmt4, 0(%esp)
    call printf

    #### ---- ptr++ ----
    movl -44(%ebp), %eax
    addl $4, %eax
    movl %eax, -44(%ebp)

    #### ---- printf fmt4 (2) ----
    movl -44(%ebp), %eax
    subl $-24, %eax
    movl %eax, %ebx
    movl $4, %ecx
    xorl %edx, %edx
    divl %ecx
    movl %eax, %ebx               # ptr - p

    movl -44(%ebp), %eax
    movl (%eax), %ecx             # *ptr
    subl $-20, %ecx
    movl $4, %eax
    xorl %edx, %edx
    divl %eax
    movl %eax, %ecx               # *ptr - arr

    movl -44(%ebp), %eax
    movl (%eax), %edx             # *ptr
    movl (%edx), %edx             # **ptr

    movl %edx, 12(%esp)
    movl %ecx, 8(%esp)
    movl %ebx, 4(%esp)
    movl $fmt4, 0(%esp)
    call printf

    #### ---- ptr++ ----
    movl -44(%ebp), %eax
    addl $4, %eax
    movl %eax, -44(%ebp)

    #### ---- printf fmt4 (3) ----
    movl -44(%ebp), %eax
    subl $-24, %eax
    movl %eax, %ebx
    movl $4, %ecx
    xorl %edx, %edx
    divl %ecx
    movl %eax, %ebx               # ptr - p

    movl -44(%ebp), %eax
    movl (%eax), %ecx             # *ptr
    subl $-20, %ecx
    movl $4, %eax
    xorl %edx, %edx
    divl %eax
    movl %eax, %ecx               # *ptr - arr

    movl -44(%ebp), %eax
    movl (%eax), %edx             # *ptr
    movl (%edx), %edx             # **ptr

    movl %edx, 12(%esp)
    movl %ecx, 8(%esp)
    movl %ebx, 4(%esp)
    movl $fmt4, 0(%esp)
    call printf

    #### ---- exit(0) ----
    movl $0, 0(%esp)
    call exit

