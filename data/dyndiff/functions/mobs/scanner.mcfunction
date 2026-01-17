# Выбираем враждебных мобов без тега обработки
execute as @e[type=#dyndiff:affected_mobs,tag=!dd.processed] run function dyndiff:mobs/apply_buffs