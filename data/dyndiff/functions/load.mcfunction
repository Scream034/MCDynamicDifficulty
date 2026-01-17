# # --- Scoreboards для статистики ---
# # Глобальная сложность
scoreboard objectives add dd.global_score dummy "Global Difficulty"
# Постоянная надбавка (от смертей и особых событий)
scoreboard objectives add dd.perm_add dummy "Permanent Difficulty"
# Временные переменные для вычислений
scoreboard objectives add dd.math dummy

# # --- Статистика игроков ---
# # Уровень опыта
scoreboard objectives add dd.xp level "XP Level"
# Отслеживание смерти для штрафов
scoreboard objectives add dd.deaths deathCount
# Вспомогательный скор для детекта изменения смерти
scoreboard objectives add dd.last_deaths dummy
# Опыт в предыдущий тик (чтобы узнать сколько потеряли)
scoreboard objectives add dd.last_xp dummy

# # --- Ресурсы (Богатство) ---
scoreboard objectives add dd.mined_dia mined:diamond_ore
scoreboard objectives add dd.mined_ancient mined:ancient_debris
scoreboard objectives add dd.crafted_netherite crafted:netherite_ingot
scoreboard objectives add dd.beacon_interact minecraft.custom:minecraft.interact_with_beacon

# --- Таймер обновления ---
scoreboard objectives add dd.timer dummy

tellraw @a [{"text":"[Dynamic Difficulty]","color":"red","bold":true},{"text":" System Initialized.","color":"gray"}]