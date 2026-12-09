# load_use.s - demo corta del unico stall del procesador (ir con Paso).
# El addi necesita t0 apenas el lw lo lee de memoria: el dato sale al final
# de MEM y el addi lo necesita al principio de EX -> 1 ciclo de stall.
# Resultado esperado: t0 = 10 (palabra 10 de la memoria), t1 = 11, en 7 ciclos.

        lw    t0, 40(zero)    # t0 = Memoria[40] = palabra 10 = 10
        addi  t1, t0, 1       # usa t0 enseguida: STALL de 1 ciclo -> 11
        halt
