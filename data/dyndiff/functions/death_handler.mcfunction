# Проверяем, умер ли игрок в этом тике
execute if score @s dd.deaths > @s dd.last_deaths run {
    # Игрок умер. Проверяем, сколько опыта у него БЫЛО (хранится в last_xp)
    # Если было больше 30 уровней, добавляем +50 к постоянной сложности
    execute if score @s dd.last_xp matches 30.. run scoreboard players add #world dd.perm_add 50
    execute if score @s dd.last_xp matches 30.. run tellraw @a [{"selector":"@s","color":"yellow"},{"text":" died with high XP! World difficulty increased permanently.","color":"dark_red"}]
    
    # Если было от 15 до 29, добавляем +15
    execute if score @s dd.last_xp matches 15..29 run scoreboard players add #world dd.perm_add 15
    
    # Обновляем счетчик смертей
    scoreboard players operation @s dd.last_deaths = @s dd.deaths
}

# Сохраняем текущий опыт как "предыдущий" для следующего тика
scoreboard players operation @s dd.last_xp = @s dd.xp