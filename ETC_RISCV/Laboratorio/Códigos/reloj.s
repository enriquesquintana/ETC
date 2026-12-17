                ##########################################################
                # Segmento de datos
                ##########################################################

                .data
reloj:          .word 0                # HH:MM:SS (3 bytes de menor peso)

cad_asteriscos: .string "\n  **************************************"
cad_horas:      .string "\n   Horas: "
cad_minutos:    .string " Minutos: "
cad_segundos:   .string " Segundos: "
cad_reloj_en_s: .string "\n   Reloj en segundos: "

                ##########################################################
                # Segmento de código
                ##########################################################

                .text
                .globl __start

__start:        la a0, reloj
                jal imprime_reloj

salir:          li a7, 10               # Código de exit (10)
                ecall                   # Última instrucción ejecutada


                ##########################################################
                # Subrutina que imprime el valor del reloj
                # Entrada: a0 con la dirección de la variable reloj
                ##########################################################

imprime_reloj:  mv t0, a0
                la a0, cad_asteriscos   # Dirección de la cadena
                li a7, 4                # Código de print_string
                ecall

                la a0, cad_horas        # Dirección de la cadena
                li a7, 4                # Código de print_string
                ecall

                lbu a0, 2(t0)           # Lee el campo HH
                li a7, 1                # Código de print_int
                ecall

                la a0, cad_minutos      # Dirección de la cadena
                li a7, 4                # Código de print_string
                ecall

                lbu a0, 1(t0)           # Lee el campo MM
                li a7, 1                # Código de print_int
                ecall

                la a0, cad_segundos     # Dirección de la cadena
                li a7, 4                # Código de print_string
                ecall

                lbu a0, 0(t0)           # Lee el campo SS
                li a7, 1                # Código de print_int
                ecall

                la a0, cad_asteriscos   # Dirección de la cadena
                li a7, 4                # Código de print_string
                ecall
                ret

                ##########################################################
                # Subrutina que imprime los segundos calculados
                # Entrada: a0 con los segundos a imprimir
                ##########################################################

imprime_s:      mv t0, a0
                la a0, cad_asteriscos   # Dirección de la cadena
                li a7, 4                # Código de print_string
                ecall

                la a0, cad_reloj_en_s   # Dirección de la cadena
                li a7, 4                # Código de print_string
                ecall

                mv a0, t0               # Valor entero a imprimir
                li a7, 1                # Código de print_int
                ecall

                la a0, cad_asteriscos   # Dirección de la cadena
                li a7, 4                # Código de print_string
                ecall
                ret

                ##########################################################
                # Subrutina que incrementa el reloj en una hora
                # Entrada: a0 con la dirección del reloj
                # Salida: reloj incrementado en memoria
                # Nota: 23:MM:SS -> 00:MM:SS
                ##########################################################

pasa_hora:      lbu t0, 2(a0)           # t0 = HH
                addi t0, t0, 1          # t0 = HH++
                li t1, 24
                beq t0, t1, H24         # Si HH==24 se pone HH a cero
                sb t0, 2(a0)            # Escribe HH++
                j fin_pasa_hora
H24:            sb zero, 2(a0)          # Escribe HH a 0
fin_pasa_hora:  ret
