# Зомби - Танки
execute if entity @s[type=zombie] run item replace entity @s armor.head with diamond_helmet{Enchantments:[{id:"protection",lvl:2}]}
execute if entity @s[type=zombie] run item replace entity @s armor.chest with diamond_chestplate
execute if entity @s[type=zombie] run item replace entity @s weapon.mainhand with diamond_sword{Enchantments:[{id:"sharpness",lvl:2}]}

# Скелеты - Снайперы
execute if entity @s[type=skeleton] run item replace entity @s weapon.mainhand with bow{Enchantments:[{id:"power",lvl:3},{id:"punch",lvl:1}]}
execute if entity @s[type=skeleton] run item replace entity @s armor.head with diamond_helmet

# Криперы - Заряженные
# Внимание: заряженные криперы очень опасны для построек. 
# Если хотите без разрушений, лучше просто баффать скорость и взрывной радиус через NBT ExplosionRadius
execute if entity @s[type=creeper] run data merge entity @s {ExplosionRadius:5, powered:1b}

# Пауки
execute if entity @s[type=spider] run effect give @s regeneration 9999 0 true
execute if entity @s[type=spider] run attribute @s minecraft:generic.max_health modifier add 7-7-7-7-7 "SpiderTank" 1.0 multiply_base