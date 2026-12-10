# DEBUG : affiche dans le chat les PV de chaque entite de test
execute as @e[tag=stlboy_test] run tellraw @a [{"selector":"@s"},{"text":" : "},{"nbt":"Health","entity":"@s","color":"gold"},{"text":" PV"}]
