# Garde les $(n) cibles les plus proches touchees par le raycast (tag stlboy_aim) et efface les autres marques ; macro : $(n) = perforation
$tag @e[tag=stlboy_rc,sort=nearest,limit=$(n)] add stlboy_aim
tag @e[tag=stlboy_rc] remove stlboy_rc
