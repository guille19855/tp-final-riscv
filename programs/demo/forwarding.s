# forwarding.s - demo corta de forwarding (ir con Paso).
# Cada add usa el resultado de la instruccion anterior, que todavia no se
# escribio en el banco de registros. No hay ningun stall.
# Resultado esperado: t1 = 6, t2 = 9, t3 = 12, en 8 ciclos.

        li    t0, 3           # t0 = 3
        add   t1, t0, t0      # t0 de EX/MEM (forwarding 10)         -> 6
        add   t2, t1, t0      # t1 de EX/MEM (10), t0 de MEM/WB (01) -> 9
        add   t3, t2, t0      # t0: bypass del banco (WB escribe mientras ID lee) -> 12
        halt
