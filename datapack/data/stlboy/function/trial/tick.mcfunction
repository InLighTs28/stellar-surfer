# Chronique (toutes les secondes, en tant que le joueur)
execute unless entity @s[tag=stlboy_surfer] run return 0
function stlboy:trial/setup
execute unless entity @s[tag=stlboy_chron] run function stlboy:trial/init
execute unless entity @s[tag=stlboy_compat4] run function stlboy:compat/grant
execute unless entity @s[tag=stlboy_rcp_focus] run function stlboy:compat/recipes
function stlboy:shrine/seek
