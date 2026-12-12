# Index des scores (genere par doc_index.py, ne pas editer a la main)

97 objectifs crees par `scoreboard objectives add` (surtout dans `load.mcfunction`).
Colonne « utilise dans » : les dossiers qui citent l'objectif le plus souvent (nombre de fichiers).
Les faux joueurs `#nom` sont des variables (ex. `#own stlboy.tmp` = identifiant du Surfer en cours) ; `stlboy.const` ne contient que des constantes.

| objectif | critere | sens | utilise dans |
|---|---|---|---|
| `stlboy.bage` | dummy |  | function/breath (3), function/load.mcfunction (1) |
| `stlboy.bcd` | dummy | surf : recharge entre deux chocs | function/surf (2), function/load.mcfunction (1) |
| `stlboy.bha` | dummy |  | function/load.mcfunction (1), function/cls (1) |
| `stlboy.bl` | dummy |  | function/blessing (2), predicate (2), function/load.mcfunction (1) |
| `stlboy.blast` | dummy | surf : tick du dernier choc vu | function/surf (2), function/load.mcfunction (1) |
| `stlboy.bqx` | dummy | surf : position precedente x (milliemes) pour detecter un choc | function/surf (2), function/load.mcfunction (1) |
| `stlboy.bqy` | dummy | surf : position precedente y (milliemes) | function/surf (2), function/load.mcfunction (1) |
| `stlboy.bqz` | dummy | surf : position precedente z (milliemes) | function/surf (2), function/load.mcfunction (1) |
| `stlboy.bstars` | dummy |  | function/load.mcfunction (1), function/origin (1), powers (1) |
| `stlboy.bstk` | dummy | surf : serie de ticks bloque contre un mur | function/surf (3), function/load.mcfunction (1) |
| `stlboy.cad` | dummy |  | function/load.mcfunction (1), function/breath (1), function/origin (1), powers (1) |
| `stlboy.cexp` | dummy |  | function/breath (3), function/load.mcfunction (1) |
| `stlboy.chain` | dummy |  | function/breath (4), function/load.mcfunction (1), function/origin (1) |
| `stlboy.cid` | dummy |  | function/breath (14), function/load.mcfunction (1), function/origin (1) |
| `stlboy.clast` | dummy |  | function/load.mcfunction (1), function/cosmic (1) |
| `stlboy.const` | dummy | constantes (#10 = 10, #-1 = -1 ...) pour multiplier / diviser | function/orb (10), function/breath (8), function/anchor (3), function/cls (2) |
| `stlboy.cown` | dummy |  | function/breath (2), function/load.mcfunction (1), predicate (1) |
| `stlboy.cwait` | dummy |  | function/breath (6), function/load.mcfunction (1) |
| `stlboy.deaths` | deathCount | morts du joueur (critere deathCount), lu par death/ pour la perte de Poussiere | function/load.mcfunction (1), function/death (1), function/trial (1), powers (1) |
| `stlboy.dl` | dummy |  | function/orb (4), function/load.mcfunction (1), function/origin (1) |
| `stlboy.dust` | dummy | affichage : barre de Poussiere du rang en cours | function/debug (1), function/origin (1) |
| `stlboy.dx` | dummy |  | function/orb (8), function/load.mcfunction (1), function/origin (1) |
| `stlboy.dy` | dummy |  | function/orb (8), function/load.mcfunction (1), function/origin (1) |
| `stlboy.dz` | dummy |  | function/orb (8), function/load.mcfunction (1), function/origin (1) |
| `stlboy.fall` | dummy |  | function/load.mcfunction (1), function/origin (1), powers (1) |
| `stlboy.fid` | dummy |  | function/cls (4), function/load.mcfunction (1), predicate (1) |
| `stlboy.fl` | dummy | projete par une orbe : ticks restants avant de pouvoir s'ecraser | function/orb (3), function/load.mcfunction (1) |
| `stlboy.fly` | dummy |  | function/breath (2), function/load.mcfunction (1), function/origin (1) |
| `stlboy.fmk` | dummy | valeur du marqueur Figura (Rang, palette, orbe, eclat codes en un nombre) | function/fig (1), function/origin (1) |
| `stlboy.fpl` | dummy |  | function/load.mcfunction (1) |
| `stlboy.fv` | dummy | projete par une orbe : vitesse mesuree (au carre) pour savoir si le choc blesse | function/orb (4), function/load.mcfunction (1) |
| `stlboy.gate` | dummy |  | function/end (2), function/load.mcfunction (1) |
| `stlboy.glow` | dummy |  | function/aura (2), function/load.mcfunction (1) |
| `stlboy.hch` | dummy | chance de Traque par coup, en % | function/load.mcfunction (1), function/hunt (1), predicate (1) |
| `stlboy.hud` | trigger | trigger du menu de reglages du HUD (/trigger stlboy.hud) | function/hud (3), function/load.mcfunction (1), function/aura (1) |
| `stlboy.inf` | dummy | competence Distance infinie : duree restante | function/skills (3), function/load.mcfunction (1) |
| `stlboy.infcd` | dummy | competence Distance infinie : recharge | function/skills (2), function/load.mcfunction (1) |
| `stlboy.jn` | dummy | etape du Journal-guide (ce que le Journal conseille ensuite) | function/journal (4), function/load.mcfunction (1), function/shrine (1), powers (1) |
| `stlboy.juggle` | dummy |  | function/load.mcfunction (1), function/origin (1), powers (1) |
| `stlboy.kstart` | dummy |  | function/load.mcfunction (1), function/dust (1), function/origin (1) |
| `stlboy.kwin` | dummy |  | function/load.mcfunction (1), function/dust (1), function/origin (1) |
| `stlboy.life` | dummy | duree de vie restante (ticks) d'une entite d'effet (eclat, poussiere, orbe) | function/ofx (6), function/orb (6), function/fx (4), function/anchor (2) |
| `stlboy.lvl` | dummy |  | function/orb (11), powers (3), function/breath (2), function/ofx (2) |
| `stlboy.mgc` | dummy |  | function/magnet (2), function/load.mcfunction (1) |
| `stlboy.mgo` | dummy |  | function/magnet (3), function/load.mcfunction (1) |
| `stlboy.mgt` | dummy |  | function/magnet (2), function/load.mcfunction (1) |
| `stlboy.mid` | dummy |  | function/trial (2), function/load.mcfunction (1) |
| `stlboy.mvt` | dummy |  | function/breath (2), function/load.mcfunction (1) |
| `stlboy.mvx` | dummy |  | function/breath (2), function/load.mcfunction (1) |
| `stlboy.mvy` | dummy |  | function/breath (2), function/load.mcfunction (1) |
| `stlboy.mvz` | dummy |  | function/breath (2), function/load.mcfunction (1) |
| `stlboy.nd` | dummy |  | function/orb (3), function/load.mcfunction (1), function/origin (1) |
| `stlboy.oid` | dummy |  | function/ofx (5), function/load.mcfunction (1), predicate (1) |
| `stlboy.own` | dummy | proprietaire d'une entite creee par un Surfer (= son stlboy.sid) ; teste par le predicat stlboy:owned contre #own stlboy.tmp | function/orb (6), function/breath (5), function/ofx (4), function/trial (3) |
| `stlboy.ox` | dummy | position d'une orbe en vol (axe x, en centiemes de bloc) | function/orb (11), function/load.mcfunction (1), function/origin (1) |
| `stlboy.oy` | dummy | position d'une orbe en vol (axe y, en centiemes de bloc) | function/orb (11), function/load.mcfunction (1), function/origin (1) |
| `stlboy.oz` | dummy | position d'une orbe en vol (axe z, en centiemes de bloc) | function/orb (11), function/load.mcfunction (1), function/origin (1) |
| `stlboy.pack` | dummy | reglages globaux du pack : #rt palier du ciel (gamerule sky_tier), #pt palier de difficulte du modpack... | function/pack (19), powers (2), function/load.mcfunction (1), function/cosmic (1) |
| `stlboy.pal` | dummy | palette de couleurs du Surfer (suit sa classe) | function/breath (5), function/mp (3), function/anchor (2), function/load.mcfunction (1) |
| `stlboy.palx` | dummy |  | function/debug (2), function/load.mcfunction (1), function/mp (1) |
| `stlboy.pt` | dummy |  | function/orb (6), function/load.mcfunction (1), function/origin (1), powers (1) |
| `stlboy.py` | dummy |  | function/load.mcfunction (1), function/origin (1), powers (1) |
| `stlboy.rank` | dummy | affichage : Rang | function/debug (1), function/origin (1) |
| `stlboy.rayd` | dummy |  | function/load.mcfunction (1), function/breath (1), function/origin (1), powers (1) |
| `stlboy.rayt` | dummy |  | function/load.mcfunction (1), function/breath (1), function/origin (1), powers (1) |
| `stlboy.res` | dummy |  | function/load.mcfunction (1), function/orb (1), function/origin (1), predicate (1) |
| `stlboy.respec` | trigger | trigger du realignement de l'arbre (/trigger stlboy.respec) | function/respec (2), function/load.mcfunction (1), function/hud (1), function/journal (1) |
| `stlboy.rk` | dummy |  | function/orb (2), function/load.mcfunction (1), function/origin (1) |
| `stlboy.rr` | dummy |  | function/blessing (3), function/load.mcfunction (1) |
| `stlboy.rsp` | dummy |  | function/load.mcfunction (1), function/respec (1) |
| `stlboy.sfh` | dummy |  | function/cls (3), function/load.mcfunction (1) |
| `stlboy.sfl` | dummy |  | function/cls (3), function/load.mcfunction (1) |
| `stlboy.sfo` | dummy |  | function/cls (3), function/load.mcfunction (1) |
| `stlboy.sfw` | dummy |  | function/cls (3), function/load.mcfunction (1) |
| `stlboy.shc` | dummy |  | function/fig (2), function/load.mcfunction (1) |
| `stlboy.sid` | dummy | identifiant du Surfer, 1 a 5 (multijoueur), donne par mp/assign | powers (15), function/mp (7), function/dust (4), function/trial (3) |
| `stlboy.slot` | dummy |  | function/load.mcfunction (1), function/origin (1), powers (1) |
| `stlboy.sntot` | dummy |  | function/orb (2), function/load.mcfunction (1), function/hud (1), function/origin (1) |
| `stlboy.stars` | dummy |  | function/breath (10), function/load.mcfunction (1), function/origin (1), powers (1) |
| `stlboy.still` | dummy |  | function/load.mcfunction (1), function/breath (1) |
| `stlboy.throw` | dummy |  | function/load.mcfunction (1), function/origin (1), powers (1) |
| `stlboy.tick` | dummy |  | function/load.mcfunction (1), function/origin (1) |
| `stlboy.tmp` | dummy | variables de calcul (#nom), jamais gardees d'un tick a l'autre | function/breath (47), function/orb (35), function/trial (27), powers (17) |
| `stlboy.total` | dummy | affichage : Poussiere totale | function/debug (1), function/origin (1) |
| `stlboy.tpref` | dummy | epreuve choisie avec les fleches du Journal | function/shrine (2), function/load.mcfunction (1) |
| `stlboy.tq` | dummy |  | function/dlg (2), function/load.mcfunction (1), powers (1) |
| `stlboy.tr` | dummy | epreuve en cours : 0 aucune, 1 Anneaux, 2 Meteores, 3 Echos, 4 Horizon, 5 Constellations, 6 La Faim, 7 Miroir | function/trial (20), function/shrine (3), function/dlg (2), function/journal (1) |
| `stlboy.tra` | dummy | essais par sanctuaire | function/trial (2) |
| `stlboy.trd` | deathCount | morts pendant l'epreuve (critere deathCount) : 1+ = epreuve ratee | function/trial (3) |
| `stlboy.trh` | dummy | compteur de l'epreuve (anneaux traverses, coups pris...) | function/trial (15), function/origin (1) |
| `stlboy.trr` | dummy | boules de feu renvoyees (epreuve du Miroir) | function/trial (5), function/load.mcfunction (1), function/origin (1) |
| `stlboy.trt` | dummy | ticks ecoules dans l'epreuve en cours | function/trial (20), function/origin (1) |
| `stlboy.vy` | dummy |  | function/load.mcfunction (1), function/origin (1), powers (1) |
| `stlboy.wd` | dummy |  | function/orb (3), function/load.mcfunction (1), function/origin (1) |
| `stlboy.whday` | dummy |  | function/orb (2), function/load.mcfunction (1) |
| `stlboy.wj` | dummy |  | function/orb (4), function/load.mcfunction (1) |
| `stlboy.y` | dummy |  | function/load.mcfunction (1), function/origin (1), powers (1) |
