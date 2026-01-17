# Зомби
execute if entity @s[type=zombie] run item replace entity @s armor.head with iron_helmet
execute if entity @s[type=zombie] run item replace entity @s armor.chest with iron_chestplate
execute if entity @s[type=zombie] run item replace entity @s weapon.mainhand with iron_sword{Enchantments:[{id:"sharpness",lvl:1}]}

# Скелеты
execute if entity @s[type=skeleton] run item replace entity @s weapon.mainhand with bow{Enchantments:[{id:"power",lvl:1}]}
execute if entity @s[type=skeleton] run item replace entity @s armor.head with iron_helmet

# Пауки - эффект невидимости иногда
execute if entity @s[type=spider] run effect give @s strength 9999 0 true