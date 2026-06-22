import struct

# Машинные коды MIPS32 Little Endian для нашего теста:
instructions = [
    # 1. li $v0, 4001 (Системный вызов exit)
    0x24020fa1, 
    # 2. li $a0, 0 (Код возврата 0 - Успех)
    0x24040000, 
    # 3. syscall (Вызов ядра Linux)
    0x0000000c, 
    # 4. nop (Слот задержки)
    0x00000000  
]

# Записываем инструкции в бинарный файл
with open("emulator.bin", "wb") as f:
    for instr in instructions:
        f.write(struct.pack("<I", instr))

print("Чистый бинарный файл emulator.bin успешно создан.")

