# Accueil (1.2.8), une seule fois : ou regarder pour savoir quoi faire (en tant que le joueur)
tag @s add stlboy_welcomed
tellraw @s ["", {"text": "\n✦ ", "color": "gold"}, {"translate": "stlboy.welcome.1", "fallback": "Aster wakes inside you. You are a Stellar Surfer.", "color": "gold", "bold": true}]
tellraw @s ["", {"text": "  ➤ ", "color": "aqua"}, {"translate": "stlboy.welcome.2", "fallback": "Aster's Journal [%s]: your rank, your powers, and always your next step.", "color": "aqua", "with": [{"keybind": "key.stlboy.journal", "color": "white", "bold": true}]}]
tellraw @s ["", {"text": "  ➤ ", "color": "light_purple"}, {"translate": "stlboy.welcome.3", "fallback": "Skill Tree [%s]: spend the points your ranks give you.", "color": "light_purple", "with": [{"keybind": "key.apoli.skill_tree", "color": "white", "bold": true}]}]
tellraw @s ["", {"text": "  ➤ ", "color": "gray"}, {"translate": "stlboy.welcome.4", "fallback": "Stardust comes from ores, foes and the Trials of Aster. Rank 1 is 200 away.\n", "color": "gray"}]
playsound stlboy:cosmic.chime player @s ~ ~ ~ 0.5 1.0
