.data
    pede_a:        .asciiz "digite o valor para A (0 ou 1): "
    pede_b:        .asciiz "digite o valor para B (0 ou 1): "
    pede_c:        .asciiz "digite o valor para C (0 ou 1): "
    msg_resultado: .asciiz "\nO resultado da expressao S e: "

.text
.globl main

main:
    li   $v0, 4
    la   $a0, pede_a
    syscall

    li   $v0, 5
    syscall
    move $s0, $v0

    li   $v0, 4
    la   $a0, pede_b
    syscall

    li   $v0, 5
    syscall
    move $s1, $v0

    li   $v0, 4
    la   $a0, pede_c
    syscall

    li   $v0, 5
    syscall
    move $s2, $v0

    move $a0, $s0
    move $a1, $s1
    move $a2, $s2

    jal calcular_expressao

    move $s3, $v0

    li   $v0, 4
    la   $a0, msg_resultado
    syscall

    li   $v0, 1
    move $a0, $s3
    syscall

    li   $v0, 10
    syscall

calcular_expressao:
    xori $t0, $a1, 1
    xori $t1, $a0, 1
    xori $t2, $a2, 1

    or $t3, $a0, $t0
    or $t3, $t3, $a2

    or $t4, $a0, $t0
    or $t4, $t4, $t2

    or $t5, $t1, $a1
    or $t5, $t5, $a2

    or $t6, $t1, $t0
    or $t6, $t6, $t2

    and $t7, $t3, $t4
    and $t7, $t7, $t5
    and $v0, $t7, $t6		#esse v0 vai ser o resultado final, pq é feito pra retornar valores de uma função

    jr $ra
