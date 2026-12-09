# bytes.s - demo corta de stores y loads de un byte (sb, lb, lbu, lw).
# La palabra 1 de la memoria (direccion 4) arranca valiendo 1.
# sb escribe SOLO el byte bajo; lb extiende el signo y lbu con ceros.
# Resultado esperado: t1 = -1 (0xffffffff), t2 = 255 (0xff),
# t3 = 0x000000ff y la palabra 1 de la memoria = 0x000000ff, en 9 ciclos.

        li    t0, -1          # t0 = 0xffffffff
        sb    t0, 4(zero)     # byte 4 = 0xff (los otros 3 bytes no cambian)
        lb    t1, 4(zero)     # 0xff con signo  -> 0xffffffff = -1
        lbu   t2, 4(zero)     # 0xff sin signo  -> 0x000000ff = 255
        lw    t3, 4(zero)     # la palabra entera -> 0x000000ff
        halt
