# Сброс
scoreboard players set #current_calc dd.math 0

# 1. XP * 2
scoreboard players set #total_xp dd.math 0
execute as @a run scoreboard players operation #total_xp dd.math += @s dd.xp
scoreboard players operation #total_xp dd.math *= 2 const
scoreboard players operation #current_calc dd.math += #total_xp dd.math

# 2. Алмазы / 2
scoreboard players set #total_dia dd.math 0
execute as @a run scoreboard players operation #total_dia dd.math += @s dd.mined_dia
scoreboard players operation #total_dia dd.math /= 2 const
scoreboard players operation #current_calc dd.math += #total_dia dd.math

# 3. Незерит * 10
scoreboard players set #total_netherite dd.math 0
execute as @a run scoreboard players operation #total_netherite dd.math += @s dd.crafted_netherite
scoreboard players operation #total_netherite dd.math *= 10 const
scoreboard players operation #current_calc dd.math += #total_netherite dd.math

# 4. Игроки * 15
scoreboard players set #p_count dd.math 0
execute as @a run scoreboard players add #p_count dd.math 1
scoreboard players operation #p_count dd.math *= 15 const
scoreboard players operation #current_calc dd.math += #p_count dd.math

# 5. Перманентная сложность
scoreboard players operation #current_calc dd.math += #world dd.perm_add

# Финализируем
scoreboard players operation #world dd.global_score = #current_calc dd.math