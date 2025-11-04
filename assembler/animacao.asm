loop:
    LOAD fill_count    # Carrega o contador (80)
    STORE count_temp   # Salva o contador na variável temporária
fill_red:
    LOAD color_red     # Carrega a cor VERMELHA (48) no Acumulador
    STVI               # Salva ACC (Vermelho) em vaddr, e vaddr++
    
    LOAD count_temp    # Carrega o contador (80, 79, ...)
    SUB one            # Decrementa o contador
    STORE count_temp   # Salva o novo valor
    JNZ fill_red       # Se contador != 0, continua preenchendo

    LOAD d1_reset      # Carrega valor do delay externo
    STORE d1           # Salva no contador de delay 1
l1_delay_1:
    LOAD d2_reset      # Carrega valor do delay interno
    STORE d2           # Salva no contador de delay 2
l2_delay_1:
    LOAD d2
    SUB one
    STORE d2
    JNZ l2_delay_1   # Loop interno
    LOAD d1
    SUB one
    STORE d1
    JNZ l1_delay_1   # Loop externo

    LOAD fill_count    # RE-CARREGA o contador (80)
    STORE count_temp   # Salva o contador
fill_green:
    LOAD color_green   # Carrega a cor VERDE (12) no Acumulador
    STVI               # Salva ACC (Verde) em vaddr, e vaddr++

    LOAD count_temp    # Carrega o contador (80, 79, ...)
    SUB one            # Decrementa o contador
    STORE count_temp   # Salva o novo valor
    JNZ fill_green     # Se contador != 0, continua preenchendo

    LOAD d1_reset
    STORE d1
l1_delay_2:
    LOAD d2_reset
    STORE d2
l2_delay_2:
    LOAD d2
    SUB one
    STORE d2
    JNZ l2_delay_2 # Loop interno
    LOAD d1
    SUB one
    STORE d1
    JNZ l1_delay_2 # Loop externo

    LOAD fill_count    # RE-CARREGA o contador (80)
    STORE count_temp   # Salva o contador
fill_blue:
    LOAD color_blue    # Carrega a cor AZUL (3) no Acumulador
    STVI               # Salva ACC (Azul) em vaddr, e vaddr++

    LOAD count_temp    # Carrega o contador (80, 79, ...)
    SUB one            # Decrementa o contador
    STORE count_temp   # Salva o novo valor
    JNZ fill_blue      # Se contador != 0, continua preenchendo
    
    LOAD d1_reset
    STORE d1
l1_delay_3:
    LOAD d2_reset
    STORE d2
l2_delay_3:
    LOAD d2
    SUB one
    STORE d2
    JNZ l2_delay_3  # Loop interno
    LOAD d1
    SUB one
    STORE d1
    JNZ l1_delay_3  # Loop externo
    
    LOAD one           # Carrega 1 (não-zero)
    JNZ loop           # Pula de volta para o início (loop infinito)


.one 1
.count_temp 0      # Variável temporária para o loop de preenchimento
.fill_count 80     # Constante para 80 pixels do framebuffer

.d1 0              # Variável temporária para delay externo
.d2 0              # Variável temporária para delay interno
.d1_reset 50       # Valor de reset do delay (mais curto = mais rápido)
.d2_reset 50       # Valor de reset do delay

.color_red 48    # 0x30 (0b110000)
.color_green 12  # 0x0C (0b001100)
.color_blue 3    # 0x03 (0b000011)

# Inicializa a tela com 80 pixels pretos (0)
.video 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0