# Affiche le prix du realignement (en tant que le joueur)
execute unless entity @s[tag=stlboy_surfer] run return 0
tellraw @s ["",{"text":"\n✦ ","color":"light_purple"},{"translate":"stlboy.respec.title","fallback":"Realign the Stars","color":"light_purple","bold":true}]
tellraw @s ["",{"text":"  ","color":"gray"},{"translate":"stlboy.respec.info","fallback":"Every skill and your class return to the sky, and all your Skill Points come back. Price: a quarter of your current Stardust bar (never your Rank). Once every 20 minutes.","color":"gray"}]
tellraw @s ["",{"text":"  "},{"text":"[","color":"dark_purple"},{"translate":"stlboy.respec.confirm","fallback":"✦ Realign","color":"light_purple","clickEvent":{"action":"run_command","value":"/trigger stlboy.respec set 2"},"hoverEvent":{"action":"show_text","contents":{"translate":"stlboy.respec.hover","fallback":"Pay and reset the Stellar Path","color":"gray"}}},{"text":"]","color":"dark_purple"}]
