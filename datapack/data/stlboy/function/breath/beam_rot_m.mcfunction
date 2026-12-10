# Copie le quaternion n° $(i) de la table stlboy:rot dans stlboy:beam (oriente le modele du rayon) ; macro : $(i) = index
$data modify storage stlboy:beam qz set from storage stlboy:rot q[$(i)].z
$data modify storage stlboy:beam qw set from storage stlboy:rot q[$(i)].w
