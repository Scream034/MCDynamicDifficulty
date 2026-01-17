# Только для зомби и скелетов
execute if entity @s[type=zombie] run item replace entity @s armor.head with leather_helmet{Enchantments:[{id:"protection",lvl:1}]}
execute if entity @s[type=zombie] run item replace entity @s armor.chest with leather_chestplate
execute if entity @s[type=skeleton] run item replace entity @s armor.head with chainmail_helmet

# Криперам даем скорость
execute if entity @s[type=creeper] run attribute @s minecraft:generic.movement_speed modifier add 6-6-6-6-6 "CreeperSpeed" 0.1 multiply_base