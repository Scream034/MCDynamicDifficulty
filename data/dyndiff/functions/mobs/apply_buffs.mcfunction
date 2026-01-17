# Помечаем моба как обработанного, чтобы не баффать бесконечно
tag @s add dd.processed

# Читаем текущую сложность
scoreboard players operation #temp_score dd.math = #world dd.global_score

# --- TIER 1: Сложность 100+ (Начало игры, но есть прогресс) ---
execute if score #temp_score dd.global_score matches 100..249 run function dyndiff:mobs/gear_tier1

# --- TIER 2: Сложность 250+ (Середина игры, алмазы) ---
execute if score #temp_score dd.global_score matches 250..499 run function dyndiff:mobs/gear_tier2

# --- TIER 3: Сложность 500+ (Эндгейм, ад) ---
execute if score #temp_score dd.global_score matches 500.. run function dyndiff:mobs/gear_tier3

# --- Скалирование здоровья (Линейное) ---
# Чем выше сложность, тем больше HP (через атрибуты)
# Формула: Базовое + (Score / 50) * 10%
# В 1.20.1 проще добавить фиксированный модификатор на основе диапазона

# 200+ Score -> +20% HP, +1 Dmg
execute if score #temp_score dd.global_score matches 200.. run attribute @s minecraft:generic.max_health modifier add 1-1-1-1-1 "DiffHP" 0.2 multiply_base
execute if score #temp_score dd.global_score matches 200.. run attribute @s minecraft:generic.attack_damage modifier add 2-2-2-2-2 "DiffDmg" 1.0 add

# 500+ Score -> +50% HP, +3 Dmg, +Speed
execute if score #temp_score dd.global_score matches 500.. run attribute @s minecraft:generic.max_health modifier add 3-3-3-3-3 "DiffHPHard" 0.5 multiply_base
execute if score #temp_score dd.global_score matches 500.. run attribute @s minecraft:generic.attack_damage modifier add 4-4-4-4-4 "DiffDmgHard" 3.0 add
execute if score #temp_score dd.global_score matches 500.. run attribute @s minecraft:generic.movement_speed modifier add 5-5-5-5-5 "DiffSpeed" 0.1 multiply_base

# Лечим моба до нового максимума (мгновенное лечение)
effect give @s instant_health 1 255 true