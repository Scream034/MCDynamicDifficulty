# Сброс временного счета
scoreboard players set #current_calc dd.math 0

# 1. Считаем вклад игроков (XP)
# Используем fake-player #total_xp для суммы
scoreboard players set #total_xp dd.math 0
execute as @a run scoreboard players operation #total_xp dd.math += @s dd.xp
# Формула: XP * 2
scoreboard players operation #total_xp dd.math *= 2 const dd.math
scoreboard players operation #current_calc dd.math += #total_xp dd.math

# 2. Считаем ресурсы (Алмазы)
scoreboard players set #total_dia dd.math 0
execute as @a run scoreboard players operation #total_dia dd.math += @s dd.mined_dia
# Формула: Diamonds / 2 (умножаем на 5, делим на 10 для точности, но тут упростим: делим на 2)
scoreboard players operation #total_dia dd.math /= 2 const dd.math
scoreboard players operation #current_calc dd.math += #total_dia dd.math

# 3. Считаем ресурсы (Незерит)
scoreboard players set #total_netherite dd.math 0
execute as @a run scoreboard players operation #total_netherite dd.math += @s dd.crafted_netherite
# Формула: Netherite * 10   
scoreboard players operation #total_netherite dd.math *= 10 const dd.math
scoreboard players operation #current_calc dd.math += #total_netherite dd.math

# 4. Количество игроков (Online scaling)
scoreboard players set #p_count dd.math 0
execute as @a run scoreboard players add #p_count dd.math 1
# Формула: Players * 15
scoreboard players operation #p_count dd.math *= 15 const dd.math
scoreboard players operation #current_calc dd.math += #p_count dd.math

# 5. Добавляем перманентную сложность (от смертей)
scoreboard players operation #current_calc dd.math += #world dd.perm_add

# 6. Финализируем
scoreboard players operation #world dd.global_score = #current_calc dd.math

# Для дебага (можно убрать)
# tellraw @a [{"text":"Current Difficulty: ","color":"gray"},{"score":{"name":"#world","objective":"dd.global_score"},"color":"red"}]

# --- Константы (нужно создать один раз, но для надежности здесь) ---
# Чтобы умножать на числа, нужно иметь их в скорборде, либо использовать константы если версия позволяет.
# В 1.20.1 operation требует score holder.
# Создаем fake players для констант, если их нет
execute unless score 2 const matches 2 run scoreboard players set 2 const 2
execute unless score 10 const matches 10 run scoreboard players set 10 const 10
execute unless score 15 const matches 15 run scoreboard players set 15 const 15