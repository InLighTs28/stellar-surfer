# Recharge reduite de 25 % (macro r = ressource ; en tant que le Surfer)
$execute store result score #cdc stlboy.tmp run resource get @s stlboy:$(r)
scoreboard players operation #cdc stlboy.tmp *= #3 stlboy.const
scoreboard players operation #cdc stlboy.tmp /= #4 stlboy.const
execute store result storage stlboy:tmp cdc.v int 1 run scoreboard players get #cdc stlboy.tmp
$data modify storage stlboy:tmp cdc.r set value "$(r)"
function stlboy:orb/cd_set with storage stlboy:tmp cdc
