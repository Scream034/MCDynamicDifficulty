# 1. Обработка смертей игроков (проверка каждый тик, чтобы не упустить момент)
execute as @a run function dyndiff:death_handler

# 2. Сканирование и усиление мобов (каждые 10 тиков = 0.5 сек)
scoreboard players add #mob_timer dd.timer 1
execute if score #mob_timer dd.timer matches 10.. run function dyndiff:mobs/scanner
execute if score #mob_timer dd.timer matches 10.. run scoreboard players set #mob_timer dd.timer 0

# 3. Пересчет глобальной сложности (каждые 100 тиков = 5 сек)
scoreboard players add #calc_timer dd.timer 1
execute if score #calc_timer dd.timer matches 100.. run function dyndiff:calc_score
execute if score #calc_timer dd.timer matches 100.. run scoreboard players set #calc_timer dd.timer 0