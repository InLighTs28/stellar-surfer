# +1 point de competence (en tant que le joueur)
execute unless entity @s[tag=stlboy_surfer] run return 0
apoli:skill_tree points add @s stlboy:stellar 1
title @s actionbar ["", {"translate": "stlboy.sp.gain", "fallback": "✦ +1 Skill Point: Skill Tree [%s] ✦", "color": "light_purple", "with": [{"keybind": "key.apoli.skill_tree", "color": "white"}]}]
playsound stlboy:cosmic.rankup player @s ~ ~ ~ 0.42 1.15
