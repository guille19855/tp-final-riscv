# alu.s - demo corta de operaciones de la ALU, con numeros chicos.
# t0 = 6 (binario 0110) y t1 = 3 (binario 0011).
# Resultado esperado: t2 = 9, t3 = 3, t4 = 2, t5 = 7, t6 = 1, en 11 ciclos.

        li    t0, 6           # t0 = 6        (0110)
        li    t1, 3           # t1 = 3        (0011)
        add   t2, t0, t1      # 6 + 3   = 9
        sub   t3, t0, t1      # 6 - 3   = 3
        and   t4, t0, t1      # 0110 AND 0011 = 0010 = 2
        or    t5, t0, t1      # 0110 OR  0011 = 0111 = 7
        slt   t6, t1, t0      # 3 < 6 ? si -> 1
        halt
