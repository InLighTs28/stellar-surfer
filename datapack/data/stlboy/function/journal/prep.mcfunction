# Journal en carte (1.2.8), en tant que le joueur ; #own deja pose
function stlboy:journal/step
# 1.2.8 carte
resource set @s stlboy:journal_gui_anim 0
resource set @s stlboy:journal_gui_np 0
resource set @s stlboy:journal_gui_nt 0
execute if entity @s[tag=stlboy_sk_orb] run resource change @s stlboy:journal_gui_np 1
execute if entity @s[tag=stlboy_sk_well] run resource change @s stlboy:journal_gui_np 1
execute if entity @s[tag=stlboy_sk_nova] run resource change @s stlboy:journal_gui_np 1
execute if entity @s[tag=stlboy_sk_sn] run resource change @s stlboy:journal_gui_np 1
execute if entity @s[tag=stlboy_sk_ray] run resource change @s stlboy:journal_gui_np 1
execute if entity @s[tag=stlboy_sk_mag] run resource change @s stlboy:journal_gui_np 1
execute if entity @s[tag=stlboy_sk_mv] run resource change @s stlboy:journal_gui_np 1
execute if entity @s[tag=stlboy_sk_absorb] run resource change @s stlboy:journal_gui_np 1
execute if entity @s[tag=stlboy_sk_anchor] run resource change @s stlboy:journal_gui_np 1
execute if entity @s[tag=stlboy_t_ring] run resource change @s stlboy:journal_gui_nt 1
execute if entity @s[tag=stlboy_t_meteor] run resource change @s stlboy:journal_gui_nt 1
execute if entity @s[tag=stlboy_t_constellation] run resource change @s stlboy:journal_gui_nt 1
execute if entity @s[tag=stlboy_t_motes] run resource change @s stlboy:journal_gui_nt 1
execute if entity @s[tag=stlboy_t_mirror] run resource change @s stlboy:journal_gui_nt 1
execute if entity @s[tag=stlboy_t_echo] run resource change @s stlboy:journal_gui_nt 1
execute if entity @s[tag=stlboy_t_horizon] run resource change @s stlboy:journal_gui_nt 1
execute if entity @s[tag=stlboy_t_wither] run resource change @s stlboy:journal_gui_nt 1
execute if entity @s[tag=stlboy_t_supernova] run resource change @s stlboy:journal_gui_nt 1
execute if entity @s[tag=stlboy_t_dragon] run resource change @s stlboy:journal_gui_nt 1
playsound stlboy:cosmic.chime player @s ~ ~ ~ 0.5 1.25
playsound stlboy:cosmic.sparkle player @s ~ ~ ~ 0.3 0.9
