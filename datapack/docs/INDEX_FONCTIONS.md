# Index des fonctions (genere par doc_index.py, ne pas editer a la main)

634 fonctions dans `data/stlboy/function/`. La phrase de chaque ligne est la premiere ligne (`# ...`) du fichier.
Un nom qui finit par `_m` est une **fonction macro** (lignes `$...`, appelee avec `function ... with storage ...` ou `{cle:valeur}`).

## breath/ (97)

- `stlboy:breath/beam` : Rayon (en tant que le joueur, chaque tick de tir)
- `stlboy:breath/beam_die1` : Extinction du rayon, etape 1 (en tant qu'une piece)
- `stlboy:breath/beam_die2` : Extinction du rayon, etape 2 (en tant qu'une piece)
- `stlboy:breath/beam_die3` : Extinction du rayon, etape 3 (en tant qu'une piece)
- `stlboy:breath/beam_end` : Fin du rayon (en tant que le joueur, chaque tick tant qu'il ne tire pas) : les pieces retrecissent puis disparaissent
- `stlboy:breath/beam_m` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:breath/beam_rot` : Angle courant du coeur du rayon : 1 tour en 9 s (en tant que le joueur)
- `stlboy:breath/beam_rot_m` : Copie le quaternion n° $(i) de la table stlboy:rot dans stlboy:beam (oriente le modele du rayon) ; macro : $(i) = index
- `stlboy:breath/beam_spawn` : Rayon : corps "monde" monte sur le joueur (vu par les autres) + rayon et eclat de 1re personne (vus par le tireur) + cube d'impact
- `stlboy:breath/cadence` : Cadence du rayon : FIXE, 1 coup (= 1 etoile) toutes les 0,25 s quel que soit le Rang -> constellation complete en 1 s (en tant que le joueur)
- `stlboy:breath/cexp` : Vie des etoiles d'une cible (en tant que la cible, chaque tick, #own = son Surfer) : 5 s apres le dernier coup, elles s'eteignent
- `stlboy:breath/charge_conv` : Charge du Souffle : des etincelles naissent sur une sphere autour de la main et convergent en un point (genere par chargeconv.py)
- `stlboy:breath/charge_fx` : Charge du Souffle (en tant que le joueur) : un noyau de lumiere discret dans la main
- `stlboy:breath/check_lens` : Lentille retiree : le rayon n'interagit plus avec la Singularite
- `stlboy:breath/check_lens_step` : Pas recursif de 1 bloc : cherche un Trou noir du joueur sur la ligne de visee (36 blocs max) ; met #lens a 1 s'il est traverse (Lentille)
- `stlboy:breath/check_prism` : Prisme retire : le rayon ne se divise plus
- `stlboy:breath/check_prism_step` : Pas recursif de 1 bloc : cherche un Trou blanc du joueur sur la ligne de visee (36 blocs max) ; met #prism a 1 s'il est traverse (Prisme)
- `stlboy:breath/const_fx` : Constellation complete : derniere etoile, le trait qui referme la figure, puis elle s'embrase et s'eteint (en tant que la cible)
- `stlboy:breath/constellation` : Constellation ! (en tant que la cible)
- `stlboy:breath/cwait` : Pause entre deux constellations (en tant que la cible, chaque tick) : a la fin, la jauge repart de zero
- `stlboy:breath/draw` : Rayon : version classique (pas a pas) ou version raycast Apoli (voir debug/ray_on et ray_off)
- `stlboy:breath/draw_ray` : Dessin du rayon en mode raycast (en tant que le joueur) : la mesure vient de stlboy:ray_len
- `stlboy:breath/draw_step` : Un pas de 0,25 bloc. Les ennemis touches sont marques ; le rayon s'arrete apres #pierce ennemis ou au premier bloc
- `stlboy:breath/exec_check` : Execution ? PV en pourcentage compares au seuil du Niveau (en tant que la cible)
- `stlboy:breath/execute` : Execution (en tant que la cible)
- `stlboy:breath/fire_wave` : Tir du Souffle (en tant que le Surfer) : une onde de lumiere s'echappe autour de lui, comme un souffle d'etoile
- `stlboy:breath/flare_burst` : Eruption solaire (Ultime) : la Constellation achevee explose (en tant que la cible)
- `stlboy:breath/grow_t` : Croissance des etoiles et traits d'une cible (en tant que la cible)
- `stlboy:breath/hit` : Pulsation qui touche (en tant que la cible)
- `stlboy:breath/hit_other` : Cible deja sous la constellation d'un autre Surfer : degats, aucune etoile (en tant que la cible)
- `stlboy:breath/hit_side` : Ennemi traverse par le rayon (pas la cible principale) : 70 % des degats, mais sa propre constellation (en tant que la cible)
- `stlboy:breath/hit_wait` : Pulsation pendant la pause entre deux constellations (en tant que la cible) : degats seuls
- `stlboy:breath/impact` : Point d'impact du rayon (en tant que le joueur, positionne au bout)
- `stlboy:breath/lock_m` : (macro)
- `stlboy:breath/lock_new` : Memorise la direction de vol au debut du tir, avec la zone morte de flight (en tant que le joueur)
- `stlboy:breath/lose` : Cette cible n'est plus touchee : sa constellation s'eteint (en tant que la cible)
- `stlboy:breath/measure` : Mesure la hitbox de la cible au quart de bloc pres (en tant que la cible)
- `stlboy:breath/miss` : Rate ou fin du tir (en tant que le joueur) : la jauge se vide ; les etoiles posees restent 5 s sur leur cible (breath/cexp)
- `stlboy:breath/momentum` : Elan du Souffle stellaire : le combat recompense le mouvement (en tant que le joueur, a chaque pulsation = 0,25 s).
- `stlboy:breath/momentum_first` : 1re pulsation d'un tir (en tant que le joueur) : lance en surf rapide = pulsation rapide (#mv 3) + bonus net (#mvf, +0,4 en plus du +0,1)
- `stlboy:breath/momentum_store` : Elan : memorise la position et l'instant de cette pulsation (en tant que le joueur)
- `stlboy:breath/new_target` : Nouvelle cible : identifiant propre, compteur d'etoiles a zero (en tant que la cible)
- `stlboy:breath/orbit` : Chaque constellation tourne lentement autour de sa propre cible (en tant que le joueur)
- `stlboy:breath/orbit_m` : Place les etoiles puis oriente les traits (macro, en tant que la cible)
- `stlboy:breath/orbit_one` : Place les etoiles d'une cible (en tant que la cible)
- `stlboy:breath/owner_check` : Une etoile ou un trait dont la cible a disparu s'eteint (en tant que la piece)
- `stlboy:breath/params` : Parametres du rayon : #max (pas de 0,25 bloc), #th (epaisseur), #pierce (en tant que le joueur)
- `stlboy:breath/pdmg` : Inflige au mob vise les degats du rayon (#pd en dixiemes de coeur) via cosmic/hit (en tant que la cible)
- `stlboy:breath/pdmg_calc` : Degats d'une pulsation (1/10 de PV) : FIXES, ni Poussiere ni Rang. On les achete dans l'arbre.
- `stlboy:breath/pdmg_side` : Degats des rayons secondaires du Prisme : 70 % de #pd, via cosmic/hit (en tant que la cible)
- `stlboy:breath/prism` : Prisme : deux rayons secondaires partent de la Nova a +-20 deg (en tant que le joueur)
- `stlboy:breath/prism_step` : Un pas d'un rayon secondaire
- `stlboy:breath/prism_vis` : Les deux rayons secondaires de la Nova, dessines a chaque tick (en tant que le joueur)
- `stlboy:breath/prism_vis_step` : Pas recursif de 0,5 bloc : dessine un rayon secondaire du Prisme (40 pas max, s'arrete au premier bloc plein)
- `stlboy:breath/pulse` : Une pulsation du Souffle stellaire (en tant que le joueur)
- `stlboy:breath/ray_end` : Place l'impact du rayon a $(d) blocs devant les yeux (fin du raycast Apoli) ; macro : $(d) = distance
- `stlboy:breath/ray_post` : Apres le raycast : garde les #pierce cibles les plus proches (en tant que le joueur)
- `stlboy:breath/ray_post_m` : Garde les $(n) cibles les plus proches touchees par le raycast (tag stlboy_aim) et efface les autres marques ; macro : $(n) = perforation
- `stlboy:breath/ray_prep` : Prepare le tir raycast (en tant que le joueur)
- `stlboy:breath/reward` : Elan de l'execution (en tant que le joueur)
- `stlboy:breath/rot_init` : Table des rotations du coeur du rayon : 180 pas de 2 degres (en tant que le joueur)
- `stlboy:breath/sb/body_m` : Corps (tourne lentement sur son axe) et eclat d'impact (macro)
- `stlboy:breath/sb/fp` : Rayon de premiere personne (en tant que le joueur ; #r = longueur en quarts de bloc, #th = palier, #bp = respiration)
- `stlboy:breath/sb/fp_die` : Disparition d'une piece de 1re personne (en tant que la piece, une fois)
- `stlboy:breath/sb/fp_m` : (macro) applique la forme du rayon et de l'eclat d'impact de premiere personne
- `stlboy:breath/sb/grow` : Invocation du rayon (en tant que le joueur) : longueur x age/4 pendant les 3 premiers ticks
- `stlboy:breath/sb/helix` : Double helice de lumiere autour du rayon (en tant que le joueur, chaque tick de tir) : du volume sous tous les angles
- `stlboy:breath/sb/helix_step` : Un point de chaque brin de l'helice (macro c/d = couleurs de la palette), puis 1,5 bloc plus loin
- `stlboy:breath/sb/len` : Longueur VISUELLE du rayon : jusqu'au premier bloc solide, dans la portee (#max, en quarts de bloc).
- `stlboy:breath/sb/len_step` : Pas recursif de 0,25 bloc : mesure la longueur libre du rayon (#vl) jusqu'a #max ou au premier bloc plein
- `stlboy:breath/sb/rotb` : Regard retourne (lacet + 180, tangage oppose) : une face qui regarde le tireur (en tant que le joueur)
- `stlboy:breath/sb/spark` : Eclats d'etoiles qui crepitent le long du rayon (en tant que le joueur) : couleur de la palette
- `stlboy:breath/sb/spark_step` : Un eclat tous les 1,5 bloc (une chance sur deux), en spirale autour du rayon (macro c, d)
- `stlboy:breath/sb/vanish` : Le rayon se replie (en tant que le joueur, une fois) : la lumiere retourne dans la main, l'impact implose
- `stlboy:breath/seg_off` : (obsolete : remplace par le modele de rayon lie a la tete)
- `stlboy:breath/seg_on` : (obsolete : remplace par le modele de rayon lie a la tete)
- `stlboy:breath/shape_m` : Forme de la cible (macro h/w) + identifiant + angle d'orbite courant
- `stlboy:breath/shapes_init` : Constellations : un carre couche a l'horizontale autour de la cible, a mi-hauteur, aligne sur le tireur (genere par consthoriz.py)
- `stlboy:breath/star_1` : 1 etoile(s) : la constellation se dessine autour de la cible (en tant que la cible) ; attend que la figure precedente se soit eteinte
- `stlboy:breath/star_2` : 2 etoile(s) : la constellation se dessine autour de la cible (en tant que la cible) ; attend que la figure precedente se soit eteinte
- `stlboy:breath/star_3` : 3 etoile(s) : la constellation se dessine autour de la cible (en tant que la cible) ; attend que la figure precedente se soit eteinte
- `stlboy:breath/stars_post` : Fin de pulsation sur une cible : dessine sa constellation ou la fait eclater (en tant que la cible)
- `stlboy:breath/stars_pre` : Debut de pulsation sur une cible : identifiant, mesure, +1 etoile (en tant que la cible)
- `stlboy:breath/sync` : Jauge d'etoiles + vie de la constellation (en tant que le joueur)
- `stlboy:breath/sync_m` : Recopie le nombre d'etoiles du Souffle dans la ressource Apoli affichee au HUD ; macro : $(st) = etoiles
- `stlboy:breath/vis/burst` : Eclat d'apparition d'une etoile de constellation (a la position de l'etoile) : flash, gerbe d'etincelles, halo
- `stlboy:breath/vis/finale` : Final de constellation (en tant que la cible, a ses pieds) : grand flash, onde d'etincelles, halo, eclat sur chaque etoile
- `stlboy:breath/vis/grow` : Croissance fluide des etoiles et des traits nes au tick precedent (macro)
- `stlboy:breath/vis/l1` : Traits de constellation retires (1.1.9) : seules les etoiles restent, en orbite autour de la cible
- `stlboy:breath/vis/l2` : Traits de constellation retires (1.1.9) : seules les etoiles restent, en orbite autour de la cible
- `stlboy:breath/vis/l3` : Traits de constellation retires (1.1.9) : seules les etoiles restent, en orbite autour de la cible
- `stlboy:breath/vis/l4` : Traits de constellation retires (1.1.9) : seules les etoiles restent, en orbite autour de la cible
- `stlboy:breath/vis/s1` : Etoile 1 de la constellation, nait a l'echelle 0 (macro, en tant que la cible)
- `stlboy:breath/vis/s2` : Etoile 2 de la constellation, nait a l'echelle 0 (macro, en tant que la cible)
- `stlboy:breath/vis/s3` : Etoile 3 de la constellation, nait a l'echelle 0 (macro, en tant que la cible)
- `stlboy:breath/vis/s4` : Etoile 4 de la constellation, nait a l'echelle 0 (macro, en tant que la cible)
- `stlboy:breath/vis/tint` : Teinte d'une etoile ou d'un trait de constellation a la palette (classe) de son proprietaire (en tant que la piece)

## orb/ (75)

- `stlboy:orb/boss_hit` : 0,5 % des PV max par pulsation (plafond 8 coeurs) (en tant que le boss)
- `stlboy:orb/cd_cut` : Recharge reduite de 25 % (macro r = ressource ; en tant que le Surfer)
- `stlboy:orb/cd_set` : Fixe la ressource de recharge stlboy:$(r) a $(v) ; macro : $(r) = ressource, $(v) = valeur
- `stlboy:orb/crash_amp` : Ecrasement de maree : degats d'impact x1,6 (en tant que la cible)
- `stlboy:orb/crash_check` : Vitesse horizontale au carre (x 1 000 000) ; un choc = elle s'effondre alors qu'un bloc touche le flanc (en tant que la cible)
- `stlboy:orb/crash_end` : Fin de la projection par une orbe : le joueur n'est plus 'projete' (en tant que le joueur)
- `stlboy:orb/crash_hit` : Choc contre un mur (macro d)
- `stlboy:orb/crash_tick` : Cibles ejectees par le Trou blanc : detection du choc contre un mur (global, chaque tick)
- `stlboy:orb/crash_try` : Etait rapide (> 0,25 bloc/tick) : a-t-elle perdu 2/3 de sa vitesse contre un bloc ? (en tant que la cible)
- `stlboy:orb/deflect` : Deflexion : un projectile entre dans le Trou blanc et repart d'ou il vient (plus vite avec la competence Deflexion) (en tant que le projectile)
- `stlboy:orb/dmg_m` : Degats cosmiques fixes d'une orbe : $(dmg) dixiemes de coeur (en tant que la cible) ; macro : $(dmg)
- `stlboy:orb/ease` : Choisit la taille du pas selon la distance a la cible (en tant que l'orbe) ; macro $(t) = well/nova
- `stlboy:orb/ease_m` : (macro) avance d'un pas vers la cible si le chemin est libre
- `stlboy:orb/expire` : Fin de vie d'une orbe : implosion visuelle, recharge (en tant que l'orbe)
- `stlboy:orb/free_tick` : Orbe relachee : derive avec son elan, s'arrete contre les blocs, s'eteint au bout de 10 s (en tant que l'orbe)
- `stlboy:orb/hit_both` : Cible touchee par une pulsation (en tant que la cible)
- `stlboy:orb/init` : Initialise la position memorisee et l'inertie d'une orbe (execute en tant que l'orbe)
- `stlboy:orb/iv` : Intervalle de pulsation (ticks) d'apres l indice de puissance de l orbe (en tant que l orbe)
- `stlboy:orb/move` : Place l'orbe a sa position memorisee (centiemes de bloc) par /tp (en tant que l'orbe)
- `stlboy:orb/move_m` : (macro)
- `stlboy:orb/nova_deflect` : Trou blanc : tout projectile (fleches, boules de feu, sorts...) qui entre dans son champ est renvoye d'ou il vient, plus vite
- `stlboy:orb/nova_dps` : Degats par seconde (x100) d apres la POUSSIERE (en tant que l orbe)
- `stlboy:orb/nova_pulse` : Pulsation de la Nova (en tant que l'orbe)
- `stlboy:orb/nova_tick_pulse` : Cadence de pulsation de l'orbe nova : 1/s au Niveau 0, 4/s au Niveau 20 (en tant que l'orbe)
- `stlboy:orb/pct_hit` : Degats en % des PV max de la cible (en tant que la cible). #pm = pour mille
- `stlboy:orb/pct_m` : Degats cosmiques d'une orbe sauf sur un allie (predicat stlboy:ally) (en tant que la cible) ; macro : $(pct)
- `stlboy:orb/proj_drop` : Arme lancee arretee net : elle retombe (et revient si elle a Loyaute)
- `stlboy:orb/release_nova` : Relache : l'orbe garde son elan (en tant que le joueur)
- `stlboy:orb/release_well` : Relache : l'orbe garde son elan (en tant que le joueur)
- `stlboy:orb/res_calc` : Palier de resistance au pull d'une creature (en tant que la creature)
- `stlboy:orb/res_scan` : Resistance au pull : recalcule (toutes les 10 ticks) le palier de chaque creature proche (en tant que l'orbe)
- `stlboy:orb/shot_hit` : Le missile percute un bloc (en tant que l'orbe / le marqueur) : recule d'un sous-pas et se plante la
- `stlboy:orb/shot_move` : 4 sous-pas d'un quart de la vitesse (en tant que l'orbe ou le marqueur du Trou de ver, position en ox/oy/oz)
- `stlboy:orb/shot_step` : Un sous-pas d'une orbe tiree : avance de (#qx,#qy,#qz), s'arrete au premier bloc plein (en tant que l'orbe)
- `stlboy:orb/shot_tick` : Orbe tiree (en tant que l'orbe) : vol de missile, 4 sous-pas par tick pour ne jamais traverser un mur fin
- `stlboy:orb/sn_cd` : Applique la recharge de la Supernova (fonction macro)
- `stlboy:orb/sn_end` : Fin de la Supernova (en tant que le joueur)
- `stlboy:orb/sn_enter` : Entree dans la Supernova (en tant que la cible)
- `stlboy:orb/sn_guard` : Anti-teleportation : un saut de plus de 3 blocs en un tick est annule (en tant que la cible)
- `stlboy:orb/sn_leave` : Sortie de la Supernova (en tant que la cible)
- `stlboy:orb/sn_pullback` : Ramene la cible la ou elle etait avant de se teleporter (en tant que la cible)
- `stlboy:orb/sn_pulse` : Pulsation de la Supernova (en tant que le joueur)
- `stlboy:orb/sn_strike` : Trou de ver frappe (en tant que le marqueur) : il part comme un missile, jusqu'au premier bloc, en emportant son champ
- `stlboy:orb/sn_tick` : Champ de Supernova : fixe, ralentit, aveugle et bloque les teleportations (en tant que le joueur)
- `stlboy:orb/sn_tp` : Teleportation de retour (fonction macro)
- `stlboy:orb/steer_nova` : Pilotage de l'orbe nova (en tant que le joueur). La distance (nd) est reglee a la molette par cosmic_fx.
- `stlboy:orb/steer_nova_m` : Pilotage de l'orbe nova, partie macro : $(d) = distance choisie. Approche amortie (rapide de loin, douce a l'arrivee).
- `stlboy:orb/steer_well` : Pilotage de l'orbe well (en tant que le joueur). La distance (wd) est reglee a la molette par cosmic_fx.
- `stlboy:orb/steer_well_m` : Pilotage de l'orbe well, partie macro : $(d) = distance choisie. Approche amortie (rapide de loin, douce a l'arrivee).
- `stlboy:orb/stop` : Contact avec un bloc : recule d'un pas et perd tout son elan (en tant que l'orbe)
- `stlboy:orb/strike` : Frappe d'orbe (en tant que le joueur, au clic d'attaque) : la premiere orbe sur la ligne de visee (4 blocs)
- `stlboy:orb/strike_hit` : L'orbe frappee part comme un missile (en tant que l'orbe) : 1,6 bloc/tick sans ralentir, en ligne droite, jusqu'au
- `stlboy:orb/strike_ray` : Rayon de frappe, pas de 0,5 bloc jusqu'a 4 blocs (en tant que le joueur). S'arrete a la premiere orbe ou au premier bloc.
- `stlboy:orb/stun` : Assomme la cible (en tant que la cible) : immobile et affaiblie 2 s, renouvele a chaque pulsation
- `stlboy:orb/supernova` : Fusion Nova + Singularite : explosion persistante et fixe (en tant que le joueur)
- `stlboy:orb/track` : Mesure le deplacement du tick (= inertie) apres un pilotage (en tant que l'orbe)
- `stlboy:orb/unfreeze` : Libere une entite figee (en tant que la cible)
- `stlboy:orb/void_proj` : Un projectile ou un sort (Iron's Spells, Hazen n Stuff, Ars Nouveau / Elemental) est englouti (Trou de ver) ou brule (Souffle) (en tant que le projectile)
- `stlboy:orb/well_dps` : Degats par seconde (x100) d apres la POUSSIERE (en tant que l orbe)
- `stlboy:orb/well_pulse` : Pulsation de la Singularite (en tant que l'orbe)
- `stlboy:orb/well_tick_pulse` : Cadence de pulsation de l'orbe well : 1/s au Niveau 0, 4/s au Niveau 20 (en tant que l'orbe)
- `stlboy:orb/wh_ally` : Un allie du Surfer est emporte par le Trou de ver jusqu'au point de reapparition du Surfer (en tant que l'allie)
- `stlboy:orb/wh_dmg` : Degats du premier contact = pulsation du Trou blanc au meme niveau (en tant que la cible)
- `stlboy:orb/wh_fling` : La cible est ejectee : si le Surfer a la competence, un choc contre un mur la blessera (en tant que la cible)
- `stlboy:orb/wh_home` : Rang 10 : le coeur du Trou de ver te rend a ton point de reapparition (en tant que le Surfer)
- `stlboy:orb/wh_home_in` : Arrivee au point de reapparition (en tant que le Surfer) : un anneau d'etoiles s'ouvre au sol, la lumiere jaillit
- `stlboy:orb/wh_home_m` : (macro x y z bx bz d) voyage vers le point de reapparition, toutes dimensions.
- `stlboy:orb/wh_home_out` : Depart par le coeur du Trou de ver (en tant que le Surfer, a sa position) : la lumiere est aspiree vers le centre
- `stlboy:orb/wh_rest` : Le chemin du retour est encore ferme (en tant que le Surfer) : minutes restantes
- `stlboy:orb/wh_touch` : Premier contact avec le Trou blanc (en tant que la cible) : la pulsation frappe AVANT que la poussee ne l'emporte
- `stlboy:orb/wh_try` : Le Surfer plonge dans le coeur de son Trou de ver (Rang 10) : retour au point de reapparition, une fois par jour Minecraft
- `stlboy:orb/wh_unload` : Relache le plus ancien chunk charge pour un voyage par le Trou de ver (planifie 5 s apres l'arrivee)
- `stlboy:orb/wh_unload_m` : (macro d bx bz)
- `stlboy:orb/wheel_down` : Molette vers le bas pendant le pilotage : rapproche l'orbe (en tant que le joueur)
- `stlboy:orb/wheel_up` : Molette vers le haut pendant le pilotage : eloigne l'orbe (en tant que le joueur). Singularite = wd, Nova = nd

## trial/ (75)

- `stlboy:trial/abort` : Abandon de l'epreuve en cours : nettoyage et message (en tant que le joueur)
- `stlboy:trial/attempt` : Un essai de moins au sanctuaire de cette epreuve : 3 essais, puis il s'effondre (le souvenir attendra un autre sanctuaire)
- `stlboy:trial/begin` : Debut commun d'une epreuve (en tant que le Surfer) : marqueur d'arene, compteur de morts, sanctuaire en cours
- `stlboy:trial/bh_caught` : Epreuve IV (Horizon) : le trou noir a rattrape le joueur, 6 degats et echec (en tant que le joueur)
- `stlboy:trial/bh_tick` : Epreuve IV (Horizon), chaque tick : le trou noir avance vers le joueur et l'aspire (en tant que le marqueur stlboy_tr_bh)
- `stlboy:trial/c_hit` : Une Constellation touche un echo d'epreuve (en tant que l'echo)
- `stlboy:trial/clean` : Remet l'epreuve a zero : scores, barre de boss, entites et poussieres de l'epreuve (en tant que le joueur)
- `stlboy:trial/consequence` : Consequence d'un echec, selon l'epreuve en cours (en tant que le Surfer, avant le nettoyage)
- `stlboy:trial/const_name` : Epreuve Constellations : nom de la barre de boss (echos restants) ; macro : $(n)
- `stlboy:trial/dust` : Poussiere en recompense d'epreuve (macro : n), en tant que le joueur
- `stlboy:trial/echo_name` : Epreuve Siege d'echos : nom de la barre de boss (echos restants) ; macro : $(n)
- `stlboy:trial/fail` : Epreuve ratee (en tant que le Surfer) : une consequence propre a chaque epreuve, un essai de moins au sanctuaire
- `stlboy:trial/gift` : Donne un present d'Aster et l'annonce ; macro : $(item), $(n) = nombre, $(name) = nom affiche
- `stlboy:trial/give` : Accorde une epreuve (macro : id) en tant que le joueur : une seule fois, +1 point
- `stlboy:trial/give0` : Idem sans point de competence (boss qui en donnent deja un)
- `stlboy:trial/height` : #h = hauteur du joueur au-dessus du sol
- `stlboy:trial/init` : Premiere ouverture de la Chronique d'Aster : tag stlboy_chron et advancement racine (en tant que le joueur)
- `stlboy:trial/meteor_dmg` : Epreuve II (Meteores) : le joueur est touche (4 degats, +1 coup) (en tant que le joueur)
- `stlboy:trial/meteor_hit` : Impact (en tant que le marqueur) : le rocher eclate en feu et fumee ; touche les joueurs proches (sans casser le terrain)
- `stlboy:trial/meteor_m` : (macro x, z, yaw) point d'impact relatif a la position d'execution
- `stlboy:trial/meteor_name` : Epreuve Meteores : nom de la barre de boss (coups pris) ; macro : $(n)
- `stlboy:trial/meteor_new` : Nouvelle meteorite (macro yaw ; a la position du point d'impact) : un rocher apparait 28 blocs plus loin dans le ciel et vise ce point
- `stlboy:trial/meteor_ring` : Bord de l'arene (a son centre) : trois anneaux de lumiere
- `stlboy:trial/meteor_rock` : Rocher de meteorite (a sa position de depart) : coeur de magma ardent et croute de basalte / blackstone
- `stlboy:trial/meteor_spawn` : Choisit un point d'impact (en tant que le joueur, a sa position) : une fois sur deux pres de lui, sinon n'importe ou dans l'arene
- `stlboy:trial/meteor_tick` : Point d'impact (en tant que le marqueur) : anneau rouge d'alerte, puis explosion quand le rocher arrive
- `stlboy:trial/meteor_wall` : Le joueur touche le bord de l'arene (en tant que le joueur) : il est renvoye a l'interieur
- `stlboy:trial/mirror_dmg` : Epreuve VII (Miroir) : le joueur est touche (4 degats, +1 coup) (en tant que le joueur)
- `stlboy:trial/mirror_hit` : Epreuve VII (Miroir) : une boule de feu explose ; touche le joueur s'il est a 3 blocs (en tant que la boule de feu)
- `stlboy:trial/mirror_m` : Epreuve VII (Miroir) : fait apparaitre une boule de feu a ($(x), $(z)) du joueur ; macro : $(x), $(z)
- `stlboy:trial/mirror_name` : Epreuve Miroir : nom de la barre de boss (renvoyees, coups) ; macro : $(n), $(h)
- `stlboy:trial/mirror_reflect` : Epreuve VII (Miroir) : une boule de feu renvoyee compte +1 (en tant que la boule de feu)
- `stlboy:trial/mirror_spawn` : Epreuve VII (Miroir) : tire une boule de feu a 6-10 blocs du joueur, tournee vers lui
- `stlboy:trial/mirror_step` : En tant que la boule de feu
- `stlboy:trial/mote_m` : Epreuve VI (La Faim) : fait apparaitre une poussiere ramassable a ($(x), $(y), $(z)) ; macro : $(x), $(y), $(z)
- `stlboy:trial/mote_spawn` : Epreuve VI (La Faim) : fait apparaitre #n poussieres au hasard autour du joueur (recursif)
- `stlboy:trial/motes_name` : Epreuve La Faim : nom de la barre de boss (poussieres ramassees) ; macro : $(n)
- `stlboy:trial/on_dragon` : Dragon de l'End tue : memoire 'dragon', point de competence, etoile du Nether et souffle du dragon (advancement chronicle/dragon, en tant que le joueur)
- `stlboy:trial/orphan` : Entite d'epreuve dont le Surfer n'a plus d'epreuve en cours (mort, deconnexion, chunk recharge plus tard) : elle disparait
- `stlboy:trial/own` : Une entite d'epreuve appartient au Surfer qui la mene (#own pose)
- `stlboy:trial/ring_fx` : Epreuve I (Anneaux) : dessine un anneau tourne vers le joueur ; le traverser le valide (en tant que le marqueur d'anneau)
- `stlboy:trial/ring_get` : Epreuve I (Anneaux) : anneau traverse, +1 et l'anneau disparait (en tant que le marqueur d'anneau)
- `stlboy:trial/ring_name` : Epreuve Anneaux : nom de la barre de boss (anneaux traverses) ; macro : $(n)
- `stlboy:trial/ring_put` : Pose un anneau ; jamais a moins de 5 blocs au-dessus du sol (le sol = surface sans feuilles)
- `stlboy:trial/run` : Chaque tick pendant une epreuve : echec hors Overworld, a la mort ou loin de l'arene, sinon tick de l'epreuve stlboy.tr (1..7) (en tant que le joueur, depuis cosmic_fx)
- `stlboy:trial/run_const` : Tick de l'epreuve Constellations : compte les echos, victoire a 0, echec apres 1300 ticks
- `stlboy:trial/run_echo` : Tick de l'epreuve Siege d'echos : compte les echos, victoire a 0, echec apres 1500 ticks
- `stlboy:trial/run_horizon` : Tick de l'epreuve Horizon : fait avancer le trou noir, victoire apres 800 ticks (40 s)
- `stlboy:trial/run_meteor` : Pluie de meteorites (en tant que le joueur) : arene fermee, rochers qui tombent de plus en plus serres
- `stlboy:trial/run_mirror` : Les boules de feu sont avancees a la main (tp) ; un coup du joueur leur donne un proprietaire : renvoyee
- `stlboy:trial/run_motes` : Tick de l'epreuve La Faim : compte les poussieres dans l'inventaire, victoire a 22, echec apres 1000 ticks
- `stlboy:trial/run_ring` : Tick de l'epreuve Anneaux : anime les anneaux, victoire a 10, echec apres 800 ticks
- `stlboy:trial/setup` : Cree les scores, constantes et la barre de boss des epreuves (appelee avant toute epreuve)
- `stlboy:trial/start_const` : Lance l'epreuve Constellations : 5 echos a abattre avec une Constellation (en tant que le joueur, au sanctuaire)
- `stlboy:trial/start_echo` : Lance l'epreuve Siege d'echos : 6 echos d'Aster a abattre (en tant que le joueur, au sanctuaire)
- `stlboy:trial/start_horizon` : Lance l'epreuve Horizon : echapper 40 s a un trou noir (en tant que le joueur, au sanctuaire)
- `stlboy:trial/start_meteor` : Lance l'epreuve Pluie de meteores : arene de 22 blocs, 2 coups = echec (en tant que le joueur, au sanctuaire)
- `stlboy:trial/start_mirror` : Lance l'epreuve Miroir : renvoyer 10 boules de feu, 2 coups = echec (en tant que le joueur, au sanctuaire)
- `stlboy:trial/start_motes` : Lance l'epreuve La Faim : ramasser 22 poussieres sur 26 (en tant que le joueur, au sanctuaire)
- `stlboy:trial/start_ring` : Lance l'epreuve Course d'anneaux : 10 anneaux en spirale devant le joueur (en tant que le joueur, au sanctuaire)
- `stlboy:trial/tick` : Chronique (toutes les secondes, en tant que le joueur)
- `stlboy:trial/try_const` : Creatif (tests) : l'epreuve demarre sans condition de Rang, de competence ni de ciel ouvert
- `stlboy:trial/try_echo` : Creatif (tests) : l'epreuve demarre sans condition de Rang, de competence ni de ciel ouvert
- `stlboy:trial/try_horizon` : Creatif (tests) : l'epreuve demarre sans condition de Rang, de competence ni de ciel ouvert
- `stlboy:trial/try_meteor` : Creatif (tests) : l'epreuve demarre sans condition de Rang, de competence ni de ciel ouvert
- `stlboy:trial/try_mirror` : Creatif (tests) : l'epreuve demarre sans condition de Rang, de competence ni de ciel ouvert
- `stlboy:trial/try_motes` : Creatif (tests) : l'epreuve demarre sans condition de Rang, de competence ni de ciel ouvert
- `stlboy:trial/try_ring` : Creatif (tests) : l'epreuve demarre sans condition de Rang, de competence ni de ciel ouvert
- `stlboy:trial/win_const` : Victoire Constellations : memoire, 90 Poussieres, choix Present / Lumiere (en tant que le joueur)
- `stlboy:trial/win_echo` : Victoire Siege d'echos : memoire, 140 Poussieres, choix Present / Lumiere (en tant que le joueur)
- `stlboy:trial/win_horizon` : Victoire Horizon : memoire, 180 Poussieres, choix Present / Lumiere (en tant que le joueur)
- `stlboy:trial/win_meteor` : Victoire Meteores : memoire, 60 Poussieres, choix Present / Lumiere (en tant que le joueur)
- `stlboy:trial/win_mirror` : Victoire Miroir : memoire, 160 Poussieres, choix Present / Lumiere (en tant que le joueur)
- `stlboy:trial/win_motes` : Victoire La Faim : memoire, 90 Poussieres, choix Present / Lumiere (en tant que le joueur)
- `stlboy:trial/win_ring` : Victoire Anneaux : memoire, 40 Poussieres, choix Present / Lumiere (en tant que le joueur)

## fx/ (60)

- `stlboy:fx/beam` : Effets du rayon (en tant que le joueur, chaque tick de tir). #r = longueur, #pt = compte a rebours de la pulsation
- `stlboy:fx/boost/1` : Ondulation du mini-boost, image 6/6 : anneau fin perpendiculaire au regard (pas de flash)
- `stlboy:fx/boost/2` : Ondulation du mini-boost, image 5/6 : anneau fin perpendiculaire au regard (pas de flash)
- `stlboy:fx/boost/3` : Ondulation du mini-boost, image 4/6 : anneau fin perpendiculaire au regard (pas de flash)
- `stlboy:fx/boost/4` : Ondulation du mini-boost, image 3/6 : anneau fin perpendiculaire au regard (pas de flash)
- `stlboy:fx/boost/5` : Ondulation du mini-boost, image 2/6 : anneau fin perpendiculaire au regard (pas de flash)
- `stlboy:fx/boost/6` : Ondulation du mini-boost, image 1/6 : anneau fin perpendiculaire au regard (pas de flash)
- `stlboy:fx/depart` : Trace laissee la ou le Surfer disparait (avant une teleportation)
- `stlboy:fx/drift` : Un grain de lumiere a une distance au hasard le long du rayon (macro : r = longueur en quarts de bloc)
- `stlboy:fx/drift_m` : Fait apparaitre une poussiere flottante a $(d) blocs devant les yeux (deux tailles selon #rn) ; macro : $(d) = distance
- `stlboy:fx/impact` : Pulsation a l'impact : gerbe d'etincelles au point vise (l'onde de choc est posee sur le rayon, voir fx/impact_at)
- `stlboy:fx/impact_at` : (macro hz, fhz) en tant que le joueur : etincelles au point vise + onde de choc posee sur le rayon (elle suit le curseur)
- `stlboy:fx/launch` : Mise en mouvement d'un grain (en tant que le grain, une seule fois)
- `stlboy:fx/nova` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/nova/0` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/nova/1` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/nova/2` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/nova/3` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/nova/4` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/nova/5` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/nova/6` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/nova/7` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/nova/8` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/nova/9` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/rot` : Direction au hasard pour un grain (en tant que le grain)
- `stlboy:fx/sn` : Trou de ver : plus de cercles d'etoiles (retires a la demande de l'auteur)
- `stlboy:fx/sn/0` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/1` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/10` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/11` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/12` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/13` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/14` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/15` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/16` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/17` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/18` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/19` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/2` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/3` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/4` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/5` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/6` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/7` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/8` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/sn/9` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/tick` : Vie des grains de lumiere (en tant que le Surfer, chaque tick)
- `stlboy:fx/well` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/well/0` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/well/1` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/well/10` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/well/11` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/well/2` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/well/3` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/well/4` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/well/5` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/well/6` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/well/7` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/well/8` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:fx/well/9` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)

## shrine/ (39)

- `stlboy:shrine/announce` : Un sanctuaire s'eveille : plus de message, seulement le pilier de lumiere et un son
- `stlboy:shrine/arch_const` : Sanctuaire de la Constellation : etoile a cinq branches et obelisques (genere par shrines.py ; en tant que le Surfer, a la position du sanctuaire)
- `stlboy:shrine/arch_echo` : Sanctuaire de l'Echo : geode d'amethyste ouverte (genere par shrines.py ; en tant que le Surfer, a la position du sanctuaire)
- `stlboy:shrine/arch_horizon` : Sanctuaire de l'Horizon : anneau d'obsidienne dresse (genere par shrines.py ; en tant que le Surfer, a la position du sanctuaire)
- `stlboy:shrine/arch_meteor` : Sanctuaire des Meteores : cratere calcine et meteorite fumante (genere par shrines.py ; en tant que le Surfer, a la position du sanctuaire)
- `stlboy:shrine/arch_mirror` : Sanctuaire du Miroir : galerie symetrique de quartz et de verre (genere par shrines.py ; en tant que le Surfer, a la position du sanctuaire)
- `stlboy:shrine/arch_motes` : Sanctuaire de la Poussiere d'etoiles : bassin et ilots flottants (genere par shrines.py ; en tant que le Surfer, a la position du sanctuaire)
- `stlboy:shrine/arch_ring` : Sanctuaire de la Course des anneaux : colonnade circulaire de quartz et de cuivre (genere par shrines.py ; en tant que le Surfer, a la position du sanctuaire)
- `stlboy:shrine/beam` : Colonne de lumiere commune a tous les sanctuaires (en tant que le Surfer, au centre du sanctuaire)
- `stlboy:shrine/choose` : Choisit l'epreuve du prochain sanctuaire -> storage stlboy:shr id ; renvoie 1 si une epreuve est disponible (en tant que le Surfer)
- `stlboy:shrine/cycle` : Fleches du Journal (macro d = 1 ou -1, en tant que le Surfer) : vise l'epreuve ouverte suivante / precedente
- `stlboy:shrine/cycle_step` : Une marche du selecteur (en tant que le Surfer) : 7 essais au plus
- `stlboy:shrine/e1` : Epreuve 1 (ring) ouverte pour ce Surfer ? (1.2.8 : ordre libre des le Rang 1)
- `stlboy:shrine/e2` : Epreuve 2 (meteor) ouverte pour ce Surfer ? (1.2.8 : ordre libre des le Rang 1)
- `stlboy:shrine/e3` : Epreuve 3 (echo) ouverte pour ce Surfer ? (1.2.8 : ordre libre des le Rang 1)
- `stlboy:shrine/e4` : Epreuve 4 (horizon) ouverte pour ce Surfer ? (1.2.8 : ordre libre des le Rang 1)
- `stlboy:shrine/e5` : Epreuve 5 (const) ouverte pour ce Surfer ? (1.2.8 : ordre libre des le Rang 1)
- `stlboy:shrine/e6` : Epreuve 6 (motes) ouverte pour ce Surfer ? (1.2.8 : ordre libre des le Rang 1)
- `stlboy:shrine/e7` : Epreuve 7 (mirror) ouverte pour ce Surfer ? (1.2.8 : ordre libre des le Rang 1)
- `stlboy:shrine/fx` : En tant que l'affichage du sanctuaire (toutes les 10 ticks)
- `stlboy:shrine/known` : Le Surfer a deja restaure ce souvenir : le sanctuaire attend un autre Surfer (en tant que le joueur)
- `stlboy:shrine/pick` : Choisit un emplacement a 32-56 blocs (macro : id), en tant que le Surfer
- `stlboy:shrine/pick_m` : Pose le sanctuaire $(id) au sol, a ($(x), $(z)) du joueur, jamais sur l'eau ni la lave ; macro : $(x), $(z), $(id)
- `stlboy:shrine/place_const` : Construit le Sanctuaire des Constellations ici : arche, faisceau, zone cliquable, etoile flottante, nom
- `stlboy:shrine/place_echo` : Construit le Sanctuaire de l'Echo ici : arche, faisceau, zone cliquable, eclat flottant, nom
- `stlboy:shrine/place_horizon` : Construit le Sanctuaire de l'Horizon ici : arche, faisceau, zone cliquable, oeil flottant, nom
- `stlboy:shrine/place_meteor` : Construit le Sanctuaire des Etoiles filantes ici : arche, faisceau, zone cliquable, boule de feu flottante, nom
- `stlboy:shrine/place_mirror` : Construit le Sanctuaire du Miroir ici : arche, faisceau, zone cliquable, coeur de la mer flottant, nom
- `stlboy:shrine/place_motes` : Construit le Sanctuaire de La Faim ici : arche, faisceau, zone cliquable, amethyste flottante, nom
- `stlboy:shrine/place_ring` : Construit le Sanctuaire de la Course d'anneaux ici : arche, faisceau, zone cliquable, anneau flottant, nom
- `stlboy:shrine/ruin` : Le souvenir est restaure : le sanctuaire s'eteint
- `stlboy:shrine/seek` : Un sanctuaire s'eveille pour la prochaine epreuve (en tant que le Surfer, 1x/s)
- `stlboy:shrine/set` : Choisit l'epreuve du prochain sanctuaire (storage stlboy:shr id) ; macro : $(id) = epreuve
- `stlboy:shrine/touch` : En tant que le Surfer qui touche un sanctuaire : lance l'epreuve correspondante (memes conditions qu'avant)
- `stlboy:shrine/use` : En tant que l'entite interaction, a sa position
- `stlboy:shrine/wg` : Un Autel dechu est proche (en tant que le Surfer)
- `stlboy:shrine/wg_echo` : Toutes les epreuves sont accomplies : l'autel rend un echo de Poussiere puis s'eteint (en tant que le Surfer)
- `stlboy:shrine/wg_place` : A la position du marqueur de l'autel (macro : id), en tant que le Surfer
- `stlboy:shrine/wg_quiet` : Aucune epreuve disponible pour ce Rang : l'autel dort (en tant que le Surfer)

## debug/ (26)

- `stlboy:debug/add` : +50 Poussiere (la barre se remplit en 2,5 s)
- `stlboy:debug/altar` : DEBUG : pose un Autel dechu (la structure du monde) 12 blocs devant toi
- `stlboy:debug/breath` : Etat du Stellar Breath : /function stlboy:debug/breath
- `stlboy:debug/clear` : DEBUG : supprime les entites de test (tag stlboy_test)
- `stlboy:debug/color` : Essaie une palette sans changer de classe : /function stlboy:debug/color {s:2}  (1 Nebuleuse, 2 Soleil, 3 Neptune, 4 Aurore, 5 Betelgeuse)
- `stlboy:debug/color_cycle` : Passe a la palette suivante (1 -> 5 -> 1)
- `stlboy:debug/cooldowns` : Remet a zero tous les temps de recharge : /function stlboy:debug/cooldowns
- `stlboy:debug/dust` : Affiche Rang, barre en cours, Poussiere totale et Niveau de puissance
- `stlboy:debug/hit` : 4 degats stlboy:cosmic a chaque zombie de test, puis affiche leurs PV
- `stlboy:debug/hp` : DEBUG : affiche dans le chat les PV de chaque entite de test
- `stlboy:debug/hunt` : Simule une Traque de 8 s
- `stlboy:debug/lose` : Perd 20 Poussiere sur la barre en cours (le Rang ne baisse jamais)
- `stlboy:debug/max` : MAX : Rang 10, verrous, dix Memoires, tous les avancements, chronique complete, points de competence
- `stlboy:debug/rank_up` : +1 Rang tout de suite, sans offrande ni epreuve (le passage de Rang normal se joue au tick suivant)
- `stlboy:debug/ray_off` : DEBUG : Souffle en mode classique (rayon pas a pas en mcfunction)
- `stlboy:debug/ray_on` : DEBUG : Souffle en mode raycast Apoli (mode par defaut, #rayv = 1)
- `stlboy:debug/reset` : Remet tout a zero : Rang, barres, verrous
- `stlboy:debug/reset_skills` : Reinitialise l'arbre de competences (points rendus) : /function stlboy:debug/reset_skills
- `stlboy:debug/ring` : Test : donne un anneau Star Blessing
- `stlboy:debug/shower` : Test : force (ou arrete) une pluie d'etoiles filantes pour le joueur, quelle que soit la date
- `stlboy:debug/shrine` : DEBUG : fait apparaitre, 8 blocs devant toi, le sanctuaire de la prochaine epreuve de ton Rang
- `stlboy:debug/trial_reset` : Oublie toutes les epreuves et Memoires (le Rang ne bouge pas)
- `stlboy:debug/trial_start` : Lance une epreuve sans conditions de Rang ni de ciel (macro id) : /function stlboy:debug/trial_start {id:"ring"}
- `stlboy:debug/trials` : Menu de test des epreuves : /function stlboy:debug/trials
- `stlboy:debug/unlock` : Ouvre les 4 verrous (Rangs 3, 5, 6, 7)
- `stlboy:debug/zombies` : Deux zombies de test immobiles, proteges du soleil : "Armure" (diamant complet) et "Nu"

## ofx/ (22)

- `stlboy:ofx/collapse` : L'orbe s'eteint : ses pieces implosent (en tant que l'orbe)
- `stlboy:ofx/cp_nova` : Nova : etincelles dorees qui jaillissent et lueur orangee (particules custom Apoli, en tant que l'orbe)
- `stlboy:ofx/cp_sn` : Supernova : pluie d'etoiles roses et or et grand halo (particules custom Apoli, en tant que le marqueur)
- `stlboy:ofx/cp_well` : Singularite : etoiles violettes qui scintillent et brume sombre (particules custom Apoli, en tant que l'orbe)
- `stlboy:ofx/die` : Une piece implose puis disparait (en tant que la piece)
- `stlboy:ofx/follow` : Les pieces suivent le centre exact de leur orbe (le client lisse le deplacement) (en tant que l'orbe, a sa position)
- `stlboy:ofx/grow` : Lie la piece a son orbe (meme identifiant, meme Surfer) et la fait grandir (macro : s)
- `stlboy:ofx/init` : Tables de rotation des orbes (appelee par load)
- `stlboy:ofx/inward` : Place le grain sur une sphere de 2,5 blocs, tourne vers le coeur (en tant que le grain)
- `stlboy:ofx/inward_sn` : Grain de Supernova : part de 5 blocs vers le centre (en tant que le grain)
- `stlboy:ofx/p_nova` : Nova : eruptions d'etincelles vers l'exterieur (en tant que l'orbe)
- `stlboy:ofx/p_sn` : Supernova : pluie de lumiere vers le centre et gerbes vers l'exterieur (en tant que le marqueur)
- `stlboy:ofx/p_well` : Singularite : la lumiere tombe en spirale vers le coeur (en tant que l'orbe)
- `stlboy:ofx/spawn_nova` : Habille une orbe Nova (en tant que l'orbe)
- `stlboy:ofx/spawn_sn` : Habille la Supernova (en tant que le marqueur) : coeur, deux nebuleuses annulaires croisees
- `stlboy:ofx/spawn_well` : Habille une orbe Singularite (en tant que l'orbe)
- `stlboy:ofx/spin` : Avance la rotation de toutes les pieces (toutes les 4 ticks)
- `stlboy:ofx/spin_m` : (macro : i = pas lent, j = pas rapide)
- `stlboy:ofx/tick` : Orbes : habillage, rotation, particules (en tant que le Surfer, chaque tick)
- `stlboy:ofx/tint` : Teinte des pieces d'orbe a la palette (classe) du proprietaire, piece par piece (genere par orbtint.py)
- `stlboy:ofx/tint_a` : Teinte des pieces d'orbe : voir ofx/tint (piece par piece)
- `stlboy:ofx/tint_b` : Teinte des pieces d'orbe : voir ofx/tint (piece par piece)

## pack/ (20)

- `stlboy:pack/compute` : Difficulte du modpack (somme des poids des mods durs detectes) -> palier #pt : 0 (0-2), 1 (3-5), 2 (6-9), 3 (10+)
- `stlboy:pack/dust` : Bonus de Poussiere selon la difficulte du modpack (macro n, en tant que le joueur) : +20 % par palier
- `stlboy:pack/dust_m` : Ajoute le bonus de Poussiere lie a la difficulte du modpack (calcule par pack/dust) ; macro : $(n) = bonus
- `stlboy:pack/rule` : Gamerule stlboy:sky_tier (-1 = detection automatique, 0 a 3 = palier force), lue toutes les 5 s
- `stlboy:pack/rule_set` : La gamerule stlboy:sky_tier a change : la recopie dans #rt stlboy.pack puis recalcule le palier du pack ; macro : $(t) = palier (-1 = auto)
- `stlboy:pack/seen/alexsmobs` : alexsmobs est installe : poids 1 dans la difficulte du modpack
- `stlboy:pack/seen/apotheosis` : apotheosis est installe : poids 2 dans la difficulte du modpack
- `stlboy:pack/seen/block_factorys_bosses` : block_factorys_bosses est installe : poids 1 dans la difficulte du modpack
- `stlboy:pack/seen/born_in_chaos_v1` : born_in_chaos_v1 est installe : poids 1 dans la difficulte du modpack
- `stlboy:pack/seen/bosses_of_mass_destruction` : bosses_of_mass_destruction est installe : poids 1 dans la difficulte du modpack
- `stlboy:pack/seen/brutalbosses` : brutalbosses est installe : poids 1 dans la difficulte du modpack
- `stlboy:pack/seen/cataclysm` : cataclysm est installe : poids 2 dans la difficulte du modpack
- `stlboy:pack/seen/enhancedai` : enhancedai est installe : poids 2 dans la difficulte du modpack
- `stlboy:pack/seen/goety` : goety est installe : poids 1 dans la difficulte du modpack
- `stlboy:pack/seen/hazennstuff` : hazennstuff est installe : poids 1 dans la difficulte du modpack
- `stlboy:pack/seen/irons_apothic_invaders` : irons_apothic_invaders est installe : poids 1 dans la difficulte du modpack
- `stlboy:pack/seen/irons_spellbooks` : irons_spellbooks est installe : poids 1 dans la difficulte du modpack
- `stlboy:pack/seen/l2hostility` : l2hostility est installe : poids 3 dans la difficulte du modpack
- `stlboy:pack/seen/mowziesmobs` : mowziesmobs est installe : poids 1 dans la difficulte du modpack
- `stlboy:pack/seen/twilightforest` : twilightforest est installe : poids 1 dans la difficulte du modpack

## skills/ (20)

- `stlboy:skills/decoy_tick` : Leurre du Pas fantome (en tant que le leurre, chaque tick) : se dissipe apres 3 s
- `stlboy:skills/dodge_fx` : Une esquive vient d'etre declenchee (en tant que le joueur)
- `stlboy:skills/dodge_up_fx` : Esquive vers le haut (double espace) : poussee d'etoile sous les pieds (en tant que le joueur)
- `stlboy:skills/ghost` : Pas fantome (en tant que le joueur) : tu disparais, et ta presence avec toi
- `stlboy:skills/infinity` : Distance infinie (en tant que le Surfer, chaque tick) : se declenche seule quand un projectile ennemi ou un monstre au contact approche
- `stlboy:skills/infinity_end` : Fin de la Distance infinie (en tant que le Surfer) : les projectiles retenus retombent
- `stlboy:skills/infinity_hold` : Un projectile ennemi touche l'infini : il s'arrete en l'air (en tant que le projectile)
- `stlboy:skills/infinity_mine` : Le projectile vient-il du Surfer lui-meme ? (en tant que le projectile)
- `stlboy:skills/infinity_on` : Distance infinie active (en tant que le Surfer) : les projectiles s'arretent net, les monstres n'avancent plus, -40 % de degats
- `stlboy:skills/infinity_start` : Debut de la Distance infinie (en tant que le Surfer)
- `stlboy:skills/move_tick` : Competences de mouvement (en tant que le joueur, chaque tick tant qu'une competence est active)
- `stlboy:skills/nroll` : Roulade nova : explosion d'etoiles (en tant que le joueur)
- `stlboy:skills/parry` : Parade d'esquive (en tant que le Surfer, pendant une esquive) : les projectiles proches brulent
- `stlboy:skills/place` : Pose le bloc tenu en main principale dans le vide, la ou tu regardes (en tant que le joueur)
- `stlboy:skills/place_do` : Pose le bloc tenu la ou le pas s'est arrete, si la case est libre
- `stlboy:skills/place_m` : setblock $(pid) ; si ca marche : particules, son, et un bloc retire de la main (sauf creatif) ; macro : $(pid) = id du bloc
- `stlboy:skills/place_step` : Pas recursif de 0,5 bloc devant le regard (8 pas max) jusqu'a un bloc plein
- `stlboy:skills/point` : +1 point de competence (en tant que le joueur)
- `stlboy:skills/surface_hurt` : Le corps de lumiere heurte une surface (en tant que le Surfer) : il se fissure un instant, des glyphes d'etoiles s'en echappent
- `stlboy:skills/wake_hit` : Sillage cometaire : degats cosmiques autour du joueur en vol (en tant que le joueur)

## cls/ (18)

- `stlboy:cls/aurora_ring` : Anneau d'aurore : les allies a 8 blocs regenerent (en tant que le Surfer, toutes les 2 s)
- `stlboy:cls/bet_hunt` : Betelgeuse : une geante rouge ne se laisse pas traquer longtemps. La Traque s'affaiblit avec le Rang (en tant que le joueur traque)
- `stlboy:cls/bet_last` : Dernier souffle : un coup fatal est evite (1 fois toutes les 5 min)
- `stlboy:cls/flare` : Eruption solaire (macro t = secondes ; en tant que la cible, #own = Surfer proprietaire)
- `stlboy:cls/flare_attr` : Valeur d'un attribut x100 (macro a) ; renvoie 0 si l'attribut n'existe pas
- `stlboy:cls/flare_end` : Fin de l'eruption solaire (en tant que la cible)
- `stlboy:cls/flare_fx` : Flammes solaires (macro y, dy, dx, s, c ; en tant que la cible)
- `stlboy:cls/flare_measure` : Mesure la hitbox de la cible pour que les flammes solaires la couvrent (en tant que la cible) : sfh / sfw en quarts de bloc
- `stlboy:cls/flare_orphan` : Nappe de flammes dont la cible a disparu (mort, dechargement) : on l'eteint (en tant que la nappe)
- `stlboy:cls/flare_resist` : Reduit la duree #fl (ticks) : Protection contre le feu -15 % par niveau sur l'armure (max -80 %), puis resistance au feu magique (Iron's Spells)
- `stlboy:cls/flare_show` : Nappe de flammes solaires a la taille de la cible, toujours face a la camera comme le feu vanilla (en tant que la cible)
- `stlboy:cls/flare_show_m` : (macro sx, sy, ty)
- `stlboy:cls/flare_tick` : Eruption solaire (en tant que la cible brulante, chaque tick) : brule comme le feu, mais ignore l'invulnerabilite
- `stlboy:cls/neb_chain` : Carte du ciel : la Constellation achevee se relie a 2 autres ennemis a 6 blocs (6 degats chacun) (en tant que la cible)
- `stlboy:cls/neb_link` : Nebuleuse : un maillon de la chaine stellaire touche cette cible (0,4 coeur cosmique + scintillement) (en tant que la cible)
- `stlboy:cls/sun_burn` : Soleil, Couronne : brulure cosmique de la cible et petite eruption (en tant que la cible)
- `stlboy:cls/sun_crown` : Couronne solaire : les ennemis a 3 blocs brulent et prennent 1 degat cosmique par seconde (en tant que le Surfer)
- `stlboy:cls/sun_nova` : Supernova intime : sous 30 % de vie, le Surfer explose (12 degats a 6 blocs, 1 fois par minute)

## memory/ (13)

- `stlboy:memory/all_ten` : Les dix Memoires resonnent : le passage vers le Rang 10 s'ouvre (en tant que le joueur, une fois)
- `stlboy:memory/awake_constellation` : Une Memoire d'Aster s'eveille (en tant que le joueur)
- `stlboy:memory/awake_dragon` : Une Memoire d'Aster s'eveille (en tant que le joueur)
- `stlboy:memory/awake_echo` : Une Memoire d'Aster s'eveille (en tant que le joueur)
- `stlboy:memory/awake_horizon` : Une Memoire d'Aster s'eveille (en tant que le joueur)
- `stlboy:memory/awake_meteor` : Une Memoire d'Aster s'eveille (en tant que le joueur)
- `stlboy:memory/awake_mirror` : Une Memoire d'Aster s'eveille (en tant que le joueur)
- `stlboy:memory/awake_motes` : Une Memoire d'Aster s'eveille (en tant que le joueur)
- `stlboy:memory/awake_ring` : Une Memoire d'Aster s'eveille (en tant que le joueur)
- `stlboy:memory/awake_supernova` : Une Memoire d'Aster s'eveille (en tant que le joueur)
- `stlboy:memory/awake_wither` : Une Memoire d'Aster s'eveille (en tant que le joueur)
- `stlboy:memory/grant_guard` : Resistances des Memoires (pouvoir cache accorde une fois)
- `stlboy:memory/tick` : Memoires d'Aster : annonces + auras (toutes les 20 ticks, en tant que le joueur)

## journal/ (12)

- `stlboy:journal/bar` : Dessine la barre de progression du rang dans le chat : #pc = pourcentage, #bar / #mx = valeur / maximum
- `stlboy:journal/bar_m` : Lit la Poussiere du palier $(r) dans #bar ; macro : $(r) = rang
- `stlboy:journal/guide_post` : Guide (1.2.8), apres les epreuves de sanctuaire : Memoire de boss qui bloque l'offrande (14 Wither, 15 Dragon, 16 Trou de ver).
- `stlboy:journal/guide_pre` : Guide (1.2.8), avant les epreuves : points de competence a depenser (12), offrande prete (13). Renvoie 1 si une etape est posee.
- `stlboy:journal/lock` : #lk = 0 si l'offrande (ou les dix Memoires) du rang #rk n'est pas encore faite, 1 sinon (en tant que le joueur)
- `stlboy:journal/next` : Prochaine etape dans le chat (bouton Details) : meme calcul que la carte (journal/step)
- `stlboy:journal/open` : Journal d'Aster : panneau dynamique (en tant que le joueur)
- `stlboy:journal/prep` : Journal en carte (1.2.8), en tant que le joueur ; #own deja pose
- `stlboy:journal/rank_m` : Ligne 'Rang N — nom du rang' du Journal en chat ; macro : $(r) = rang
- `stlboy:journal/sp_m` : Copie le nombre de points de competence dans la resource du Journal (macro)
- `stlboy:journal/step` : Journal (1.2.8) : calcule la prochaine etape dans stlboy.jn avant d'ouvrir le menu (en tant que le joueur ; #own deja pose)
- `stlboy:journal/welcome` : Accueil (1.2.8), une seule fois : ou regarder pour savoir quoi faire (en tant que le joueur)

## reward/ (12)

- `stlboy:reward/clear` : Ferme le choix Present / Lumiere apres une epreuve (remet les ressources a 0) (en tant que le joueur)
- `stlboy:reward/g1` : Present de l'Anneau : 4 eclats d'amethyste
- `stlboy:reward/g2` : Present de la Pluie de meteores : 2 diamants
- `stlboy:reward/g3` : Present du Siege d'echos : 1 lingot de netherite
- `stlboy:reward/g4` : Present de l'Horizon : 4 eclats d'echo
- `stlboy:reward/g5` : Present des Constellations : 8 fioles d'experience
- `stlboy:reward/g6` : Present de La Faim : 4 perles de l'Ender
- `stlboy:reward/g7` : Present du Miroir : 4 batons de blaze
- `stlboy:reward/g_m` : Donne le present n° $(g) (reward/g1..g7) ; macro : $(g) = numero d'epreuve
- `stlboy:reward/offer` : Fin d'epreuve (macro g = present, d = Poussiere de la Lumiere ; en tant que le Surfer) : le choix s'ouvre 2 s apres
- `stlboy:reward/take_dust` : Bouton "Lumiere" (en tant que le Surfer) : la Poussiere de l'epreuve, une seconde fois
- `stlboy:reward/take_gift` : Bouton "Present" (en tant que le Surfer)

## shard/ (12)

- `stlboy:shard/aim` : Vise-t-on un bloc a portee de main (4,5 blocs) ? (en tant que le Surfer, chaque tick)
- `stlboy:shard/burst` : Impact (en tant que l'eclat)
- `stlboy:shard/cast` : Eclat stellaire (en tant que le Surfer) : instantane, jamais interrompu
- `stlboy:shard/chan_fx` : Canalisation : de la poussiere d'etoile converge vers la main
- `stlboy:shard/cls` : Passif de classe des Eclats d'etoile (en tant que la cible touchee ; #own = Surfer proprietaire)
- `stlboy:shard/fizzle` : L'eclat s'eteint (en tant que l'eclat)
- `stlboy:shard/giant` : Eclat geant de Betelgeuse (en tant que la cible touchee) : souffle cosmique autour d'elle
- `stlboy:shard/hit` : Eclat qui touche (en tant que la cible) : 2 coeurs, 2,5 avec Pluie d'etoiles
- `stlboy:shard/init` : Initialise un Eclat qui vient d'etre tire : proprietaire, modele, duree de vie (en tant que l'item_display)
- `stlboy:shard/seek_move` : Eclat qui poursuit une cible (en tant que l'eclat, a sa position, deja tourne vers la cible) :
- `stlboy:shard/step` : Un pas d'eclat (en tant que l'eclat, a sa position) : 1,1 bloc par tick, tete chercheuse sur 5 blocs devant lui ;
- `stlboy:shard/stream` : Clic gauche maintenu, main vide, sans viser de bloc (en tant que le Surfer, chaque tick) :

## anchor/ (11)

- `stlboy:anchor/bind` : L'Ancre d'etoile se fixe : point de reapparition ici (en tant que le Surfer)
- `stlboy:anchor/cancel` : Le rituel est rompu : les etoiles s'eteignent (en tant que le Surfer)
- `stlboy:anchor/charge` : Rituel de l'Ancre d'etoile : tracer sa constellation (en tant que le Surfer, accroupi et immobile)
- `stlboy:anchor/gaze` : Le Surfer fixe cette etoile (en tant que l'etoile) : 12 ticks de regard l'allument
- `stlboy:anchor/home_fx` : Animation de la marque (en tant que la marque, une image sur deux) : couleur de la palette du proprietaire
- `stlboy:anchor/home_fx_m` : Sceau : anneau de 4 etoiles qui tourne, coeur qui pulse, lueurs qui montent (macro c)
- `stlboy:anchor/home_place` : Marque stellaire du point de reapparition (en tant que le Surfer, a l'endroit de l'ancrage)
- `stlboy:anchor/light` : Une etoile de la constellation s'allume (en tant que l'etoile)
- `stlboy:anchor/need` : Pas d'Eclat d'amethyste : le rituel ne peut pas commencer (ou s'eteint) (en tant que le Surfer)
- `stlboy:anchor/spawn` : Trois etoiles apparaissent au-dessus du Surfer, en triangle, a 10 blocs de ses yeux (en tant que le Surfer)
- `stlboy:anchor/star_fx` : Rendu d'une etoile du rituel (en tant que l'etoile) : pale tant qu'eteinte, doree une fois allumee

## mp/ (11)

- `stlboy:mp/assign` : Premiere couleur libre parmi les Surfers presents (en tant que le Surfer)
- `stlboy:mp/claim_orb` : Une orbe appartient au Surfer qui l'a invoquee (en tant que l'orbe)
- `stlboy:mp/full` : Deja 5 Surfers dans ce ciel : l'origine est refusee (en tant que le joueur)
- `stlboy:mp/give` : Attribue l'identifiant de propriete (macro : s). La couleur, elle, vient de la classe (mp/pal).
- `stlboy:mp/orph_keep` : (en tant qu'un Surfer connecte) ses morceaux de rayon restent
- `stlboy:mp/orphans` : Supprime les morceaux de rayon sans Surfer connecte (serveur, une fois par seconde)
- `stlboy:mp/pal` : Palette du Surfer = classe choisie (Serment). Nebuleuse avant tout Serment. (en tant que le Surfer, chaque tick)
- `stlboy:mp/pal_m` : Couleurs du HUD (ressource lue cote client) = palette (macro : p)
- `stlboy:mp/pal_set` : Changement de palette (en tant que le Surfer ; #p = nouvelle palette)
- `stlboy:mp/tick` : Multi-Surfer (tag minecraft:tick, une fois par tick)
- `stlboy:mp/trail` : Sillage du surf a la couleur du Surfer (en tant que le Surfer)

## blessing/ (10)

- `stlboy:blessing/align` : L'anneau prend la couleur (palette de classe) et le nom du Surfer (en tant que le Surfer)
- `stlboy:blessing/align_m` : (macro : s = identifiant du Surfer, c = couleur)
- `stlboy:blessing/align_tick` : Rituel d'alignement : 2 s a regarder l'anneau tenu (en tant que le Surfer)
- `stlboy:blessing/bind` : L'anneau se lie a son porteur : inutile a un voleur (macro : u)
- `stlboy:blessing/check` : Anneau Star Blessing (en tant que chaque joueur, toutes les 10 ticks)
- `stlboy:blessing/learn` : Apprend au joueur beni les recettes des offrandes et de l'Anneau stellaire, une seule fois (tag stlboy_rcp2) (en tant que le joueur)
- `stlboy:blessing/off` : Fin de la Benediction stellaire : le joueur n'est plus epargne par la lumiere du Surfer (en tant que le joueur)
- `stlboy:blessing/on` : Debut de la Benediction stellaire : ce joueur est epargne par les degats cosmiques de son Surfer (en tant que le joueur)
- `stlboy:blessing/scan` : Cherche un anneau lie a ce joueur (main secondaire, inventaire, emplacement Curios) (macro : u)
- `stlboy:blessing/tick` : Tick global (tag minecraft:tick) : Star Blessing. Verifie toutes les 10 ticks, pour tous les joueurs.

## aura/ (9)

- `stlboy:aura/aurora` : Aura de classe Aurore : un arc de voiles d'aurore boreale ondule derriere le Surfer ; la palette glisse lentement
- `stlboy:aura/betelgeuse` : Aura de classe betelgeuse (en tant que le Surfer, a ses pieds ; genere par auras.py)
- `stlboy:aura/glare` : Les monstres reperent le Surfer de plus loin (en tant que le monstre, chaque seconde tant qu'un Surfer brille a 48 blocs)
- `stlboy:aura/glow_decay` : Fin de la lueur (en tant que le monstre, toutes les 10 ticks) : plus de Surfer brillant a proximite = detection normale
- `stlboy:aura/nebula` : Aura de classe Nebula : nuages de gaz en spirale qui naissent autour du Surfer, grossissent et changent de couleur
- `stlboy:aura/neptune` : Aura de classe Neptune : maitrise de l'espace (plis qui se replient en orbite autour du Surfer, grand pli sous les pieds)
- `stlboy:aura/sun` : Aura de classe sun (en tant que le Surfer, a ses pieds ; genere par auras.py)
- `stlboy:aura/tick` : Aura de classe (en tant que le Surfer, a sa position, chaque tick) : particules propres au theme de la classe
- `stlboy:aura/unglare_old` : 1.2.11 (en tant que le monstre) : retire l'ancien +32 de detection permanent pose avant la 1.2.11

## hud/ (9)

- `stlboy:hud/alt` : Altitude du joueur -> jauge (macro : y)
- `stlboy:hud/apply` : Applique les jauges (fonction macro)
- `stlboy:hud/cfg` : Reglages du HUD (en tant que le joueur). Codes du /trigger stlboy.hud : voir hud/menu
- `stlboy:hud/col` : Couleurs du HUD pour la palette #p (precalculees : le client n'a plus de formule a evaluer a chaque image)
- `stlboy:hud/menu` : Menu de reglages cliquable (en tant que le joueur)
- `stlboy:hud/reset` : Reglages par defaut
- `stlboy:hud/selffx` : Option : masquer ses propres particules de classe (aura, trainee) a la premiere personne ; les autres joueurs les voient toujours
- `stlboy:hud/sync` : Recopie la vie restante des orbes et du champ de Supernova dans des jauges (en tant que le joueur)
- `stlboy:hud/tick` : HUD Sigil + effets (en tant que le Surfer, chaque tick)

## surf/ (9)

- `stlboy:surf/bump` : Surf : heurter un mur, un arbre, un plafond (en tant que le Surfer, chaque tick ou le surf le propulse).
- `stlboy:surf/bump_store` : Memorise la position (#px,#py,#pz) et le tick du dernier choc de surf (en tant que le joueur)
- `stlboy:surf/crash` : Collision en surf (en tant que le Surfer). #want = vitesse voulue (millieme de bloc/tick) au moment du choc.
- `stlboy:surf/crash_m` : Degats d'ecrasement de surf ($(d) PV, type fly_into_wall) (en tant que le joueur) ; macro : $(d)
- `stlboy:surf/crash_try` : une seule collision par seconde (stlboy.bcd = gametime du dernier choc)
- `stlboy:surf/land` : Le surf touche le sol (en tant que le Surfer, appele par flight.land avant la fin du surf) :
- `stlboy:surf/stun_tick` : Sonne apres un crash (en tant que le Surfer, chaque tick) : plus de surf, des etoiles tournent autour de la tete
- `stlboy:surf/wall_hit` : 1.2.10 Un vrai mur ? (en tant que le Surfer, appele par surf.bump quand le deplacement reel s'effondre)
- `stlboy:surf/wall_reset` : Remet a zero les drapeaux de contact bloc (#wxp/#wxn/#wyp/#wyn/#wzp/#wzn) avant que surf.bump les teste

## magnet/ (7)

- `stlboy:magnet/gate` : 1.2.8 multi : l'aimant ne prend que ce qui est plus pres de toi que de tout autre joueur (en tant que l'objet ; #own = Surfer)
- `stlboy:magnet/pull_m` : Attire les objets avec une vraie vitesse (fluide a tout framerate) (en tant que le joueur ; macro : rad, st)
- `stlboy:magnet/release` : (en tant qu'un objet) plus personne ne l'attire : il retombe
- `stlboy:magnet/step` : Vide : ancien effet remplace (les orbes utilisent ofx/* et des particules custom)
- `stlboy:magnet/tick` : Aimant a objets (en tant que le joueur) : portee et vitesse selon le Rang + competences
- `stlboy:magnet/vel` : Glisse doucement l'objet vers le joueur (en tant que l'objet) : vitesse visee = 8 % de l'ecart par tick,
- `stlboy:magnet/xp_m` : Orbes d'experience (macro : rad)

## compat/ (6)

- `stlboy:compat/clr` : Retire un effet (macro id) ; echoue en silence si l'effet n'existe pas
- `stlboy:compat/eff` : Effet cache de 12 s (macro id) ; echoue en silence si l'effet n'existe pas
- `stlboy:compat/grant` : Compat optionnelle : accorde les pouvoirs caches (une seule fois). Une erreur ici est sans consequence si un mod manque.
- `stlboy:compat/recipes` : Focus et Orbit Ring dans le livre de recettes des Surfers, une seule fois, a partir du Rang 2 (Asteroid), quand les Focus s'eveillent.
- `stlboy:compat/space_first` : 1.2.8 compat Ad Astra / Stellaris : premier pas d'un Surfer hors de la Terre (en tant que le joueur, une fois)
- `stlboy:compat/temp` : Corps de lumiere : ni chaud, ni froid, ni soif (toutes les 5 s, effets caches de 12 s).

## dust/ (6)

- `stlboy:dust/boss_dragon` : Recompense du Dragon de l'End : +400 de Poussiere (declenche par l'advancement dust/boss_dragon, en tant que le joueur)
- `stlboy:dust/boss_guardian` : Recompense du Gardien ancien : +150 de Poussiere (declenche par l'advancement dust/boss_guardian, en tant que le joueur)
- `stlboy:dust/boss_warden` : Recompense du Warden : +250 de Poussiere (declenche par l'advancement dust/boss_warden, en tant que le joueur)
- `stlboy:dust/boss_wither` : Recompense du Wither : +300 de Poussiere et memoire 'wither' (declenche par l'advancement dust/boss_wither, en tant que le joueur)
- `stlboy:dust/kill_gain` : Poussiere d'un ennemi tue (en tant que le joueur, macro n = PV max / 10, voir dust/kill_hp)
- `stlboy:dust/kill_hp` : Poussiere d'un ennemi tue (en tant que le joueur) : n = PV max de la cible / 10, au moins 1, sans plafond par monstre

## path/ (6)

- `stlboy:path/buy` : (macro) s = id du skill, n = numero de l'etoile dans l'ecran. Memes verifications que l'ecran Apoli.
- `stlboy:path/deny` : Etoile pas encore achetable : son de refus
- `stlboy:path/open` : Ouvre la Voie stellaire (bouton du Journal), en tant que le joueur
- `stlboy:path/points` : Copie les points de competence de l'arbre stlboy:stellar dans la resource de l'ecran
- `stlboy:path/points_m` : (macro) sp = points de competence
- `stlboy:path/turn` : Changement de page : demi-fondu et petit son, en tant que le joueur

## death/ (5)

- `stlboy:death/lose` : En tant que le joueur qui vient de mourir : perd 10 % de sa barre de Poussiere (jamais son Rang)
- `stlboy:death/lose7` : Au Rang max (10) : perd 10 % de la Poussiere accumulee au-dela du Rang
- `stlboy:death/lose7_m` : Retire $(l) (negatif) a la Poussiere totale ; macro : $(l) = perte
- `stlboy:death/lose_m` : A la mort : retire 10 % de la barre de Poussiere du rang $(r) (jamais le rang lui-meme) (en tant que le joueur) ; macro : $(r) = rang
- `stlboy:death/lose_m2` : Applique la perte $(l) au palier $(r) et au total de Poussiere ; macro : $(r) = rang, $(l) = perte negative

## origin/ (5)

- `stlboy:origin/cleanup` : Nettoyage complet quand un joueur perd l'origine Stellar Surfer (en tant que l'ancien Surfer)
- `stlboy:origin/rv1` : Nettoyage a la perte de l'origine : retire tous les powers donnes par la source stlboy:compat (en tant que le joueur)
- `stlboy:origin/rv2` : Nettoyage a la perte de l'origine : retire le power de compatibilite Iron's Spells (en tant que le joueur)
- `stlboy:origin/rv3` : Nettoyage a la perte de l'origine : retire le power de compatibilite Hazennstuff (en tant que le joueur)
- `stlboy:origin/rv4` : Nettoyage a la perte de l'origine : retire le power memory_guard (en tant que le joueur)

## respec/ (5)

- `stlboy:respec/ask` : Affiche le prix du realignement (en tant que le joueur)
- `stlboy:respec/do` : Paye et remet l'arbre a zero (en tant que le joueur)
- `stlboy:respec/pay10` : Prix du realignement au rang 10 : 25 % de la Poussiere au-dela de 20 250 (en tant que le joueur)
- `stlboy:respec/pay_m` : Prix du realignement : 25 % de la barre de Poussiere du rang $(r) (en tant que le joueur) ; macro : $(r) = rang
- `stlboy:respec/trigger` : Realigner les etoiles (en tant que le joueur) : 1 = afficher le prix, 2 = payer et remettre l'arbre a zero (points rendus)

## team/ (5)

- `stlboy:team/aur_halo` : Halo (Aurore, style soutien) : les autres joueurs a 6 blocs recoivent Vitesse I (en tant que le Surfer, toutes les 2 s)
- `stlboy:team/bet_shadow` : Ombre du geant (Betelgeuse, equipe) : les autres joueurs a 5 blocs recoivent Resistance I (en tant que le Surfer, toutes les 2 s)
- `stlboy:team/ferry` : Passeur (Neptune, equipe) : le Trou de ver emporte aussi les joueurs accroupis a 10 blocs (en tant que le joueur emporte)
- `stlboy:team/neb_guide` : Etoiles guides (Nebuleuse, equipe) : une Constellation achevee donne Force I 5 s aux autres joueurs a 12 blocs (en tant que le Surfer)
- `stlboy:team/sun_warm` : Lumiere du foyer (Soleil, equipe) : les autres joueurs a 6 blocs recoivent Resistance au feu (en tant que le Surfer, toutes les 2 s)

## grace/ (4)

- `stlboy:grace/glow` : Lueur d'etoile (en tant que le Surfer, toutes les 10 ticks) : une lumiere douce le suit quand la Grace est basse
- `stlboy:grace/glow_kill` : (en tant que le marqueur de lueur)
- `stlboy:grace/glow_off` : Eteint la lueur du Surfer (#own deja pose)
- `stlboy:grace/glow_on` : (en tant que le Surfer, a la case de ses yeux)

## offer/ (4)

- `stlboy:offer/astral` : Offrande : Astral Crystal -> ouvre le passage vers le Rank 3 — Comet (en tant que le joueur)
- `stlboy:offer/core` : Offrande : Dead Star Core -> ouvre le passage vers le Rank 5 — Red Giant (en tant que le joueur)
- `stlboy:offer/echo` : Offrande : Void Echo -> ouvre le passage vers le Rank 6 — Pulsar (en tant que le joueur)
- `stlboy:offer/heart` : Offrande : Supernova Heart -> ouvre le passage vers le Rank 7 — Supernova (en tant que le joueur)

## cosmic/ (3)

- `stlboy:cosmic/boss_pct` : Starbreaker : +2 % des PV max d'un boss (plafond 30 coeurs) ajoutes a la Constellation (en tant que le boss)
- `stlboy:cosmic/hit` : Coup cosmique unique (macro cd ; en tant que la cible) : les porteurs de l'anneau sont epargnes
- `stlboy:cosmic/hit_do` : (macro cd) applique le coup cosmique, attribue au Surfer proprietaire

## dlg/ (3)

- `stlboy:dlg/ask` : Sanctuaire touche, conditions remplies (en tant que le Surfer, a la position du sanctuaire) : le dialogue demande avant de lancer
- `stlboy:dlg/go` : Bouton "Affronter l'epreuve" (en tant que le Surfer, a sa position)
- `stlboy:dlg/launch` : Lance l'epreuve stlboy.tq (en tant que le Surfer, a la position du sanctuaire)

## fig/ (3)

- `stlboy:fig/mark` : Marqueur pour l'avatar Figura (en tant que le Surfer, toutes les secondes) :
- `stlboy:fig/mark_m` : Pose le marqueur lu par l'avatar Figura : Respiration aquatique cachee de niveau $(r) (Rang, palette, orbe, eclat codes, voir fig/mark) ; macro : $(r)
- `stlboy:fig/shard` : Signal pour l'avatar Figura (en tant que le Surfer) : un eclat vient vraiment de partir.

## shower/ (3)

- `stlboy:shower/fx` : Etoile filante dans le ciel du Surfer (en tant que lui, la nuit, sous le ciel ; 1 fois sur 4)
- `stlboy:shower/on` : Pluie d'etoiles filantes reelle en cours (en tant que le Surfer, toutes les 5 s) : annonce une seule fois par pluie
- `stlboy:shower/streak` : Une trainee : quelques particules lancees dans la meme direction, vues seulement par le Surfer

## end/ (2)

- `stlboy:end/gate_check` : Passerelles de l'End (en tant que le Surfer, dans l'End, 1 tick sur 4) : le Surfer ne peut pas lancer de perle,
- `stlboy:end/gate_go` : Le Surfer touche une passerelle de l'End (en tant que le Surfer, positionne au coin du bloc de passerelle)

## firmament/ (2)

- `stlboy:firmament/say` : Annonce l'Etoile du Firmament n° $(n) (titre au joueur, message a tous) ; macro : $(n) = numero
- `stlboy:firmament/star` : Une etoile du Firmament s'allume (en tant que le Surfer)

## (racine)/ (1)

- `stlboy:load` : Objectifs et nettoyage de l'origine

## calc/ (1)

- `stlboy:calc/rank` : En tant que le joueur : #rk = Rang (0-10), #sl = indice de puissance 0-20 pilote par le Rang (stats globales)

## float/ (1)

- `stlboy:float/lift_up` : (Re)apparition : le Surfer se souleve du sol (en tant que le joueur). 2,5 blocs si la place le permet, sinon 1,2.

## hunt/ (1)

- `stlboy:hunt/chance` : Chance qu'un coup declenche la Traque (en tant que le Surfer) : 100 % au Rang 0, -8,5 % par Rang, 15 % au Rang 10 (jamais 0)

## vis/ (1)

- `stlboy:vis/tick` : Les orbes et la Supernova sont maintenant des modeles GeckoLib portes par leurs minions : nettoyage des anciens affichages

