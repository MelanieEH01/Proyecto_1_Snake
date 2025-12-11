# INITIALIZE
# dpad's variables
li s0, 1 #step_x
li s1, 0 #step_y

# head's position (x1, y1)
li s2, 5 # x1
li s3, 5 # y1

# tile's position (x1, y1)
li s4, 5 # x2
li s5, 4 # y2

# reward's position (x3, y3)
li s6, 3 # x3
li s7, 3 # y3
li s8, 0  # reward

# time counter
li s9, 0
# Address to write first position
li t2, 0xFFFF0000          # dirección base
sw s2, 0(t2)               # Mem[t2] = x1
sw s3, 4(t2)               # Mem[t2+4] = y1



reward:
    # nueva posición de la recompensa
    # Esta es la manera mas simple de generar numeros pseudo aleatorios
    # Es suficiente para este juego
    addi s8, s8, 1 # reward =+ 1
    li t0, 97           
    mul t1, s6, t0      # t1 = x3 * 97 Multiplico x3 por un numero primo

    li t2, 34           # rango en y
    li t3, 24           # rango en x
    
    rem s6, t1, t2      # x3 = (x3 * 97) mod 24
    rem s7, t1, t3 
    
    # y3 = (x3 * 97) mod 34
    # Luego de calcular la nueva posición (x3, y3)
    # Se enciende el respectivo led (nueva recompensa)
    li t0, 0xF0000000      # Base address of LED Matrix
    li t1, 35
    addi s6, s6, -8           
    mul t4, s7, t1         # t4 = y3 * 35
    add t4, t4, s6         # t4 = y3 * 35 + x3
    slli t4, t4, 2         # t3 = t4 * 4 
    add t5, t0, t4         # t5 = address of LED(x3,y3)
    li t6, 0x000000FF      # RGB = 0x0000FF  (B=255, azul)
    sw t6, 0(t5)           # store word (write color)
    
    j del_tile



check_step:
    # INITIALIZE PERIFEREALS
    li t0, 0xf0000000 #D_PAD_UP
    li t1, 0xf0000004 #D_PAD_DOWN
    li t2, 0xf0000008 #D_PAD_LEFT
    li t3, 0xf000000c #D_PAD_RIGHT

    lw t4, 0(t0)       # Leer UP
    lw t5, 0(t1)       # Leer DOWN
    lw t6, 0(t2)       # Leer LEFT
    lw s10, 0(t3)       # Leer RIGHT
    
    add t0, t4, t5
    add t0, t0, t6
    add t0, t0, s10
    beqz t0, new_head
    
    sub s1,t5,t4 # step_x = t5 - t4
    sub s0,s10,t6 # step_y = s10 - t6

    j new_head
    

new_head:
    add s2,s2,s1               # x1 = x1 + step_x
    add s3,s3,s0               # y1 = y1 + step_y

    # offset = (y + x*35)*4
    li t0, 0xF0000000      # Base address of LED Matrix
    li t1, 35              # N_LEDS_ROW
    mul t4, s2, t1         # t4 = x1 * N_LEDS_ROW
    add t4, t4, s3         # t4 = x1 * N_LEDS_ROW + y1
    slli t4, t4, 2         # multiply by 4 (shift left by 2)
    add t5, t0, t4         # t5 = address of LED(x1,y1)
    li t6, 0x00FF0000      # RGB = 0xFF0000  (R=255)
    sw t6, 0(t5)           # store word (write color)
    
    # Verifica si las cordenadas de la cabeza coinciden 
    bne s2, s7, del_tile
    bne s3, s6, del_tile
    
    # Si la condicion anterior se cumple, la posición de la cabeza de la serpiente es la misma que 
    # que la posición de la recompensa
    j reward


# The head's positions are saved on memory with offset
# 4 bytes per coordenate [4 bytes for x1, 4 bytes for y1]
# The base direction of positions is 0xFFFF0000  
del_tile:
    # s9 time counter
    # s2 x1
    # s3 y1
    addi s9, s9, 1             # time counter += 1
    
    # Guardar posición actual
    slli t1, s9, 3             # t1 = frame * 8
    li t0, 0xFFFF0000          # dirección base
    add t2, t0, t1             # t2 = dirección base + offset
    sw s2, 0(t2)               # Mem[t2] = x1
    sw s3, 4(t2)               # Mem[t2+4] = y1

    # Leer posición de la cola (reward frames atrás)
    # Índice de cola = s9 - s8 (frame actual - reward)
    sub t3, s9, s8             # t3 = índice de la cola
    blt t3, zero, check_step   # Si índice < 0, no hay cola que borrar
    
    slli t1, t3, 3             # t1 = índice_cola * 8
    li t0, 0xFFFF0000          # dirección base
    add t2, t0, t1             # t2 = dirección de la cola
    lw s4, 0(t2)               # s4 = x_cola
    lw s5, 4(t2)               # s5 = y_cola
    
    # Apagar LED de la cola
    li t0, 0xF0000000          # Base address of LED Matrix
    li t1, 35                  # N_LEDS_ROW
    mul t4, s4, t1             # t4 = x_cola * 35
    add t4, t4, s5             # t4 = x_cola * 35 + y_cola
    slli t4, t4, 2             # t4 = offset * 4
    add t5, t0, t4             # t5 = dirección del LED
    sw zero, 0(t5)             # Apagar LED (negro)
    
    j check_step