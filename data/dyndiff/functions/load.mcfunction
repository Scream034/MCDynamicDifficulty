# --- Scoreboards ---
scoreboard objectives add dd.global_score dummy "Global Difficulty"
scoreboard objectives add dd.perm_add dummy "Permanent Difficulty"
scoreboard objectives add dd.math dummy
scoreboard objectives add dd.xp level "XP Level"
scoreboard objectives add dd.deaths deathCount
scoreboard objectives add dd.last_deaths dummy
scoreboard objectives add dd.last_xp dummy

# --- Ресурсы ---
scoreboard objectives add dd.mined_dia mined:diamond_ore
scoreboard objectives add dd.mined_ancient mined:ancient_debris
scoreboard objectives add dd.crafted_netherite crafted:netherite_ingot
# ИСПРАВЛЕНО: Правильный критерий для 1.20.1
scoreboard objectives add dd.beacon_interact minecraft.custom:minecraft.interact_with_beacon

# --- Таймеры и Константы ---
scoreboard objectives add dd.timer dummy

# Создаем константы сразу, чтобы они были доступны всегда
scoreboard players set 2 const 2
scoreboard players set 10 const 10
scoreboard players set 15 const 15
scoreboard players set 100 const 100

tellraw @a [{"text":"[DD] ","color":"red"},{"text":"Reloaded & Updated. Debug available via: ","color":"gray"},{"text":"/function dyndiff:debug","color":"yellow","clickEvent":{"action":"suggest_command","value":"/function dyndiff:debug"}}]