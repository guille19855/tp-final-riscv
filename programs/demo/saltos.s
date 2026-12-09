# saltos.s - demo corta de saltos para la defensa (ir con Paso).
#
# Saltos resueltos en EX con predict not-taken:
#   - salto TOMADO: las 2 instrucciones que entraron detras se descartan
#     (flush) -> a0 y a1 tienen que quedar en 0. Cuesta 2 ciclos.
#   - salto NO tomado: la prediccion acerto, no se pierde nada.
# Resultado esperado: a0 = 0, a1 = 0, a2 = 7, a3 = 8, en 12 ciclos.

        li    t0, 5
        li    t1, 5
        beq   t0, t1, igual   # 5 == 5: SALTA
        li    a0, 1           # descartada (estaba en ID)
        li    a1, 1           # descartada (estaba en IF)
igual:  li    a2, 7           # destino del salto
        bne   t0, t1, fin     # 5 != 5 es falso: NO salta
        li    a3, 8           # se ejecuta normalmente
fin:    halt
