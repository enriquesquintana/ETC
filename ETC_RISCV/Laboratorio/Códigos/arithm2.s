# Varias operaciones aritméticas
# x5 = x4 - x3 + x2
# x6 = x4 + x1 - x3
        .text
        .globl __start
__start:
        addi x1,x0,10       # x1 = 10
        addi x2,x0,20       # x2 = 20
        addi x3,x0,30       # x3 = 30
        addi x4,x0,40       # x4 = 40
        sub  x5,x4,x3       # x5 = x4 - x3
        add  x5,x5,x2       # x5 = x5 + x2
        add  x6,x4,x1       # x6 = x4 + x1
        sub  x6,x6,x3       # x6 = x6 - x3
