# Cree les scores, constantes et la barre de boss des epreuves (appelee avant toute epreuve)
scoreboard objectives add stlboy.tr dummy
scoreboard objectives add stlboy.trt dummy
scoreboard objectives add stlboy.trh dummy
scoreboard players set #16 stlboy.tmp 16
bossbar add stlboy:trial {"text":"Trial"}
scoreboard objectives add stlboy.trr dummy
scoreboard objectives add stlboy.deaths deathCount
scoreboard players set #50 stlboy.tmp 50
# morts pendant l'epreuve, essais par sanctuaire
scoreboard objectives add stlboy.trd deathCount
scoreboard objectives add stlboy.tra dummy
