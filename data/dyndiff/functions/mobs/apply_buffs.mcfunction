# 1. Помечаем моба как обработанного
tag @s add dd.processed

# 2. Копируем глобальную сложность во временную переменную для вычислений
# Значение попадает в objective: dd.math
scoreboard players operation #temp_score dd.math = #world dd.global_score

# --- ОТЛАДКА (Визуализация) ---
# Если моб обрабатывается, над ним появятся частицы (злобный вилладжер)
particle minecraft:angry_villager ~ ~2 ~ 0.2 0.2 0.2 0 3 force

# --- ВЫБОР ТИРА (ИСПРАВЛЕНО: проверяем dd.math) ---
execute if score #temp_score dd.math matches 100..249 run function dyndiff:mobs/gear_tier1
execute if score #temp_score dd.math matches 250..499 run function dyndiff:mobs/gear_tier2
execute if score #temp_score dd.math matches 500.. run function dyndiff:mobs/gear_tier3

# --- АТРИБУТЫ (ИСПРАВЛЕНО: проверяем dd.math) ---

# TIER 1 (200+ Score): +20% HP, +2 Dmg
execute if score #temp_score dd.math matches 200.. run attribute @s minecraft:generic.max_health modifier add 1-1-1-1-1 "DiffHP" 0.2 multiply_base
execute if score #temp_score dd.math matches 200.. run attribute @s minecraft:generic.attack_damage modifier add 2-2-2-2-2 "DiffDmg" 2.0 add

# TIER 2 (500+ Score): Еще +50% HP, +4 Dmg, Скорость
execute if score #temp_score dd.math matches 500.. run attribute @s minecraft:generic.max_health modifier add 3-3-3-3-3 "DiffHPHard" 0.5 multiply_base
execute if score #temp_score dd.math matches 500.. run attribute @s minecraft:generic.attack_damage modifier add 4-4-4-4-4 "DiffDmgHard" 4.0 add
execute if score #temp_score dd.math matches 500.. run attribute @s minecraft:generic.movement_speed modifier add 5-5-5-5-5 "DiffSpeed" 0.1 multiply_base

# --- ЛЕЧЕНИЕ ---
# Обновляем здоровье до нового максимума через data merge
# Это сработает только если Score >= 200
execute if score #temp_score dd.math matches 200.. run data merge entity @s {Health:2000f}