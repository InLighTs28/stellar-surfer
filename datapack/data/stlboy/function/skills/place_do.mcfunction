# Pose le bloc tenu la ou le pas s'est arrete, si la case est libre
execute unless block ~ ~ ~ #stlboy:orb_passable run return 0
scoreboard players set #ok stlboy.tmp 0
function stlboy:skills/place_m with storage stlboy:tmp
