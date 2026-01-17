tellraw @s [{"text":"\n=== DD DEBUG ===","color":"gold","bold":true}]

# 1. Принудительный пересчет
function dyndiff:calc_score
tellraw @s [{"text":"Calculated Global Score: ","color":"gray"},{"score":{"name":"#world","objective":"dd.global_score"},"color":"aqua","bold":true}]

# 2. Вывод компонентов
tellraw @s [{"text":"  Players XP Contrib: ","color":"gray"},{"score":{"name":"#total_xp","objective":"dd.math"},"color":"green"}]
tellraw @s [{"text":"  Perm Diff Add: ","color":"gray"},{"score":{"name":"#world","objective":"dd.perm_add"},"color":"red"}]

# 3. Инструменты тестера
tellraw @s [{"text":"[+100 Perm Diff] ","color":"light_purple","clickEvent":{"action":"run_command","value":"/scoreboard players add #world dd.perm_add 100"}},{"text":"(Click to add difficulty)","color":"gray"}]
tellraw @s [{"text":"[RESET Diff] ","color":"red","clickEvent":{"action":"run_command","value":"/scoreboard players set #world dd.perm_add 0"}}]

# 4. Спавн тестового зомби
tellraw @s [{"text":"[Spawn Test Zombie]","color":"dark_green","bold":true,"clickEvent":{"action":"run_command","value":"/summon zombie ~ ~ ~ {CustomName:'\"Test Subject\"'}"}}]

# 5. Проверка ближайшего моба
tellraw @s [{"text":"[Check Nearest Mob HP]","color":"blue","clickEvent":{"action":"run_command","value":"/attribute @e[type=!player,sort=nearest,limit=1] minecraft:generic.max_health get"}}]