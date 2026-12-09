# funcion.s - demo corta de jal/jalr: llamar a una funcion y volver.
# jal guarda la direccion de vuelta (PC + 4) en ra y salta; ret (= jalr x0,
# 0(ra)) vuelve a esa direccion. Cada salto cuesta 2 ciclos (flush).
# Resultado esperado: a0 = 8, a1 = 1, ra = 0x08, en 13 ciclos.

        li    a0, 4           # argumento
        jal   ra, doble       # ra = 0x08 y salta a doble
        li    a1, 1           # aca vuelve
        halt
doble:  add   a0, a0, a0      # a0 = 4 + 4 = 8
        ret                   # jalr x0, 0(ra): vuelve a 0x08
