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
    pushl %ebp
    movl %esp, %ebp
    subl $44, %esp

    movl $10, -4(%ebp)
    movl $20, -8(%ebp)
    movl $30, -12(%ebp)
    movl $40, -16(%ebp)
    movl $50, -20(%ebp)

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

    leal -24(%ebp), %eax
    movl %eax, -44(%ebp)

    leal -20(%ebp), %eax
    pushl %eax
    movl -20(%ebp), %eax
    pushl %eax
    leal -20(%ebp), %eax
    pushl %eax
    pushl $fmt1
    call printf
    addl $16, %esp

    leal -24(%ebp), %eax
    pushl (%eax)
    pushl (%eax)
    pushl %eax
    pushl $fmt2
    call printf
    addl $16, %esp

    movl -44(%ebp), %eax
    pushl (%eax)
    pushl (%eax)
    pushl %eax
    pushl $fmt3
    call printf
    addl $16, %esp

    movl -44(%ebp), %eax
    addl $4, %eax
    movl %eax, -44(%ebp)

    movl -44(%ebp), %eax
    subl $-24, %eax
    movl %eax, %ebx
    movl $4, %ecx
    xorl %edx, %edx
    divl %ecx      
    movl %eax, %ebx

    movl -44(%ebp), %eax
    movl (%eax), %ecx
    subl $-20, %ecx
    movl $4, %eax
    xorl %edx, %edx
    divl %eax        
    movl %eax, %ecx

    movl -44(%ebp), %eax
    movl (%eax), %edx
    movl (%edx), %edx

    pushl %edx
    pushl %ecx
    pushl %ebx
    pushl $fmt4
    call printf
    addl $16, %esp

    movl -44(%ebp), %eax
    addl $4, %eax
    movl %eax, -44(%ebp)

    movl -44(%ebp), %eax
    subl $-24, %eax
    movl %eax, %ebx
    movl $4, %ecx
    xorl %edx, %edx
    divl %ecx
    movl %eax, %ebx

    movl -44(%ebp), %eax
    movl (%eax), %ecx
    subl $-20, %ecx
    movl $4, %eax
    xorl %edx, %edx
    divl %eax
    movl %eax, %ecx

    movl -44(%ebp), %eax
    movl (%eax), %edx
    movl (%edx), %edx

    pushl %edx
    pushl %ecx
    pushl %ebx
    pushl $fmt4
    call printf
    addl $16, %esp

    movl -44(%ebp), %eax
    addl $4, %eax
    movl %eax, -44(%ebp)

    movl -44(%ebp), %eax
    subl $-24, %eax
    movl %eax, %ebx
    movl $4, %ecx
    xorl %edx, %edx
    divl %ecx
    movl %eax, %ebx

    movl -44(%ebp), %eax
    movl (%eax), %ecx
    subl $-20, %ecx
    movl $4, %eax
    xorl %edx, %edx
    divl %eax
    movl %eax, %ecx

    movl -44(%ebp), %eax
    movl (%eax), %edx
    movl (%edx), %edx

    pushl %edx
    pushl %ecx
    pushl %ebx
    pushl $fmt4
    call printf
    addl $16, %esp

    pushl $0
    call  exit


