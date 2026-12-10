# Guide d'étude · Stellar Surfer

Ce guide explique comment l'origine **Stellar Surfer** est construite, pour que tu puisses l'étudier et t'en inspirer pour créer ta propre origine avec **Origins** et **Apoli** (NeoForge 1.21.1).
Il ne change rien au jeu : Minecraft ne lit que `pack.mcmeta` et le dossier `data/`. Ce fichier et le dossier `docs/` sont ignorés au chargement.

> Licence : le pack reste « All Rights Reserved ». Tu peux le lire, l'étudier et t'en inspirer ; pour reprendre des fichiers tels quels, demande à l'auteur.

**Fichiers à ouvrir à côté de ce guide**

| Fichier | Ce qu'il contient |
|---|---|
| [`docs/INDEX_POWERS.md`](docs/INDEX_POWERS.md) | les 131 powers : nom en jeu, visible ou caché, origine ou arbre, sous-powers, fonctions appelées |
| [`docs/INDEX_FONCTIONS.md`](docs/INDEX_FONCTIONS.md) | les 619 fonctions, dossier par dossier, avec la phrase qui dit ce que fait chacune |
| [`docs/INDEX_SCORES.md`](docs/INDEX_SCORES.md) | les objectifs de scoreboard, leur sens et où ils servent |
| [`docs/INDEX_RESSOURCES.md`](docs/INDEX_RESSOURCES.md) | les ressources Apoli avec l'id exact à taper dans `/resource` |

Les index sont générés par un script (`doc_index.py`) à partir des fichiers du pack : ils sont toujours à jour avec le code.

---

## 1. Les deux packs

| Pack | Rôle | Où l'installer |
|---|---|---|
| **Stellar Surfer** (ce datapack) | l'origine, ses powers, sa logique (fonctions), l'arbre de compétences, les recettes, les advancements, les sanctuaires | `saves/<monde>/datapacks/` |
| **Stellar Surfer RP** (resource pack) | modèles 3D, textures, HUD, polices, sons, **textes en anglais et en français** | `resourcepacks/` |

Règle d'or : **le datapack décide, le resource pack affiche.** Un texte du datapack porte une clé (`"translate": "stlboy.blessing.on"`) que le resource pack traduit, et un objet du datapack porte un numéro de modèle (`custom_model_data`) que le resource pack dessine.

## 2. Carte du datapack

Tout est rangé sous le **namespace** `stlboy` (`data/stlboy/...`). Choisis un namespace court et unique pour ta propre origine : il évite les collisions avec les autres packs.

```
data/
├── origins/origin_layers/origin.json   ajoute l'origine au calque d'origines standard (sans remplacer les autres)
├── minecraft/tags/function/            load.json (au /reload) et tick.json (chaque tick)
├── stlboy/
│   ├── origins/stellarsurfer.json      L'ORIGINE : icône, impact, nom, description, liste des powers
│   ├── powers/                         les powers Apoli (131 fichiers JSON)
│   ├── skill_trees/stellar.json        l'arbre de compétences (écran natif d'Apoli, touche K)
│   ├── function/                       la logique en mcfunction, un dossier par système
│   ├── keybinds/                       les touches propres à l'origine (R, X, C, B, J, V)
│   ├── gamerules/                      les gamerules propres au pack (palier du ciel, pluies, dialogues, PvP)
│   ├── advancement/                    déclencheurs (boss tués, Chronique) et succès visibles
│   ├── damage_type/cosmic.json         le type de dégâts « cosmique » de l'origine
│   ├── recipe/                         offrandes, anneaux et Focus
│   ├── predicate/                      conditions réutilisables (owned, ally, chance_half...)
│   ├── tags/                           listes de blocs, d'entités, d'objets, de types de dégâts
│   ├── item_modifier/                  ex. minus_one (retire un objet de la main)
│   └── structure/ + worldgen/          l'Autel déchu, structure générée dans le monde
└── apotheosis, curios, c, enhancedai, ...   compatibilités optionnelles avec d'autres mods
```

### Les dossiers de fonctions

| Dossier | Système |
|---|---|
| `breath/` | Souffle stellaire : le laser (raycast, perforation, Prisme, Lentille, dégâts) |
| `orb/`, `ofx/`, `vis/` | les orbes : Trou noir, Trou blanc, Trou de ver, Supernova, et leurs effets |
| `trial/`, `shrine/`, `dlg/`, `reward/`, `memory/` | la Chronique d'Aster : sanctuaires, 7 épreuves, dialogues, récompenses, Mémoires |
| `fx/`, `aura/`, `shower/` | effets visuels : particules custom Apoli, auras de classe, étoiles filantes |
| `skills/`, `cls/`, `team/` | effets des compétences de l'arbre, des 5 classes et des bonus d'équipe |
| `shard/`, `anchor/`, `magnet/`, `surf/`, `float/` | Éclats, Ancre d'étoile, aimant à objets, collisions du surf, lévitation |
| `dust/`, `death/`, `respec/`, `offer/`, `calc/`, `firmament/` | progression : Poussière d'étoile, rangs, perte à la mort, réalignement, offrandes, Firmament |
| `journal/`, `hud/` | interface : Journal d'Aster (fenêtre et chat), HUD Sigil |
| `mp/`, `blessing/`, `hunt/`, `grace/` | multijoueur (5 Surfers, couleurs, propriété), Bénédiction des alliés, Traque, Grâce |
| `pack/`, `compat/` | difficulté du modpack détectée, compatibilité avec d'autres mods |
| `origin/`, `end/`, `cosmic/`, `fig/` | nettoyage à la perte de l'origine, End, coup cosmique commun, marqueur Figura |
| `debug/` | commandes de test pour opérateurs (voir section 9) |

Chaque fichier `.mcfunction` commence par une ligne `# ...` qui dit **ce qu'il fait** et **en tant que qui il s'exécute** (« en tant que le joueur », « en tant que l'orbe »...). C'est la première chose à lire quand tu ouvres un fichier.

## 3. Comment ça tourne

1. **Le joueur choisit l'origine.** Origins lui donne tous les powers listés dans `origins/stellarsurfer.json`.
2. **Les powers font le travail.** Presque toute la logique part d'un power, pas du tick global :
   - `apoli:action_over_time` (tous les N ticks) appelle une fonction en tant que le joueur. Exemple : `graviton.json` > `mark` pose le tag `stlboy_surfer` chaque seconde ; `cosmic_fx.json` > `chronicle` appelle `trial/tick` chaque seconde.
   - `apoli:action_on_key_press` réagit à une touche. Les touches propres à l'origine sont déclarées dans `keybinds/` (ex. `keybinds/breath.json` = R) et utilisées sous le nom `key.stlboy.breath`.
   - `apoli:action_on_callback` agit quand un power est **gagné ou perdu** (ex. une compétence pose ou retire un tag, `cleanup.json` nettoie quand l'origine est retirée).
3. **Les fonctions font le détail** (particules, dégâts, entités), toujours en tant que le joueur ou l'entité concernée.
4. **Le tick global est minuscule.** `tags/function/tick.json` ne lance que `mp/tick` (multijoueur) et `blessing/tick` (alliés). Avantage : un joueur qui n'a pas l'origine ne coûte rien.
5. **`load.mcfunction`** (au `/reload` et à l'ouverture du monde) crée les scores, pose les constantes et supprime les restes d'entités temporaires.
6. **Perte de l'origine :** le power caché `cleanup` appelle `origin/cleanup`, qui retire tags, scores et powers donnés à part.

Le pont entre JSON et mcfunction se fait par l'action Apoli `apoli:execute_command` :

```json
{ "type": "apoli:execute_command", "command": "function stlboy:trial/tick" }
```

## 4. Les briques Apoli utilisées, avec un exemple à ouvrir

| Brique | À quoi elle sert ici | Exemple |
|---|---|---|
| `apoli:multiple` | regrouper plusieurs sous-powers sous un seul nom visible | `powers/astral_body.json` (20 sous-powers) |
| `apoli:resource` | un compteur porté par le joueur (charges, recharges, Poussière) | `powers/stardust.json` |
| `apoli:action_over_time` | une boucle par joueur | `powers/cosmic_fx.json` > `chronicle` |
| `apoli:action_on_key_press` | une capacité sur une touche | `powers/cosmic_fx.json` > `journal_key` |
| `apoli:action_on_callback` | réagir au gain ou à la perte d'un power | `powers/sk_ray.json` > `mark` |
| `apoli:overlay` | dessiner un HUD | `powers/hud.json` > `sigil` |
| `apoli:modify_damage_*`, `conditioned_attribute`, `*_immunity` | stats et résistances | `powers/astral_body.json` |
| `skill` (clé dans un power) | faire du power une compétence de l'arbre | `powers/sk_ray_far.json` |
| `apoli:gui` | une fenêtre (le Journal) | `powers/journal_gui.json` |
| `apoli:real_time`, `apoli:velocity` | conditions sur l'heure réelle, la vitesse | `powers/sky_events.json`, `powers/comet.json` |

Pour le format exact de chaque brique, la référence est la documentation d'Apoli ; ce pack montre comment elles se combinent.

## 5. Conventions à connaître pour lire le code

- **Tags d'entité** : tous commencent par `stlboy_`. `stlboy_surfer` = le joueur a l'origine. `stlboy_sk_<nom>` = le joueur possède la compétence `<nom>` (posé par le `mark` du power `sk_<nom>`). `stlboy_cls_<classe>` = classe choisie.
- **Scores** : `stlboy.<nom>`. `stlboy.tmp` contient des variables de calcul (`#own`, `#t`, `#pd`...), `stlboy.const` des constantes (`#10`, `#-1`...) parce qu'un scoreboard ne sait multiplier ou diviser que par un autre score.
- **Propriété en multijoueur** : chaque Surfer a un numéro `stlboy.sid` (1 à 5). Tout ce qu'il crée (orbe, éclat, marqueur) reçoit ce numéro dans `stlboy.own`. Avant d'appeler une fonction, un power copie le numéro du joueur dans `#own stlboy.tmp`, et le prédicat `stlboy:owned` ne garde que les entités de ce joueur. C'est ce qui permet à 5 Surfers de jouer ensemble sans voler les orbes des autres.
- **Fonctions macro** : un nom qui finit par `_m` contient des lignes `$...` avec des `$(variable)`. On l'appelle avec `function stlboy:x_m with storage stlboy:tmp` ou `function stlboy:x_m {cle:valeur}`.
- **Fonctions récursives** : `*_step` avance d'un petit pas (`positioned ^ ^ ^0.5`) et se rappelle jusqu'à un bloc plein ou une limite. C'est la façon classique de faire un rayon en mcfunction.
- **Objets custom** : un objet vanilla (éclat d'écho, structure_void, ...) avec un `custom_model_data` 7000+ et un `custom_data` pour le reconnaître. Le resource pack associe le numéro à un modèle dans `assets/minecraft/models/item/<objet>.json` (`overrides`).
- **Textes** : toujours `{"translate": "<clé>", "fallback": "<texte anglais>"}`. La clé est traduite par `assets/stlboy/lang/en_us.json` et `fr_fr.json` ; le `fallback` s'affiche si le resource pack manque.
- **Dégâts** : tout passe par `cosmic/hit {cd:N}` (N en dixièmes de cœur, en tant que la cible). Cette fonction épargne les alliés, les familiers et les PNJ, et évite qu'un même coup compte deux fois.

## 6. L'arbre de compétences

L'écran est **natif** d'Apoli (touche K). `skill_trees/stellar.json` ne décrit que l'arbre (nom, fond, condition = avoir l'origine). Chaque compétence est **un power** qui contient une clé `skill` :

```json
"skill": {
  "parent": "stlboy:sk_neb_style_hunt",
  "cost": 2,
  "condition": { "type": "apoli:resource", "resource": "stlboy:stardust_rank", "comparison": ">=", "compare_to": 3 },
  "placement": [-2.05, -6.94],
  "icon": { "item": "minecraft:ender_eye" },
  "frame": "task"
}
```

- `parent` : la compétence d'avant (les 5 classes ont pour parent l'arbre `stlboy:stellar`).
- `cost` : points de compétence ; on en gagne avec `apoli:skill_tree points add @s stlboy:stellar 1` (voir `skills/point`).
- `condition` : ici un Rang minimum, lu dans la ressource `stlboy:stardust_rank`.
- `placement` : position dans l'écran.

L'effet de la compétence est souvent un simple **tag** posé par un sous-power `mark` (`tag @s add stlboy_sk_far`), que les fonctions testent ensuite (`execute if entity @s[tag=stlboy_sk_far] ...`). Ça garde la logique au même endroit que le reste du système.

## 7. Le resource pack

```
assets/
├── minecraft/models/item/   overrides : custom_model_data -> modèle stlboy
└── stlboy/
    ├── lang/                en_us.json, fr_fr.json : TOUS les textes
    ├── models/, geo/, animations/   modèles d'objets, modèles GeckoLib des orbes
    ├── textures/            item, gui (Journal, arbre, fond de l'écran d'origine), particle (particules custom), font (HUD)
    ├── font/                polices utilisées comme images (bannières, icônes)
    └── sounds.json + sounds/   sons « stlboy:cosmic.* »
```

`/reload` recharge le datapack, **pas** le resource pack : pour voir un changement de texture, de texte ou de son, appuie sur **F3 + T**.

## 8. Ordre de lecture conseillé

1. `origins/stellarsurfer.json` : ce que reçoit le joueur.
2. `powers/graviton.json` > `mark` et `function/mp/tick.mcfunction` : comment le pack sait qui est un Surfer.
3. `powers/stardust.json` puis `function/dust/` : une progression complète (gagner de la Poussière, monter de Rang).
4. `powers/cosmic_fx.json` : un « hub » de petites boucles et de touches, chacune vers une fonction.
5. `powers/sk_ray.json` et `function/breath/` : une capacité complète, de la touche aux dégâts.
6. `function/trial/start_ring`, `trial/run_ring`, `trial/win_ring` : une épreuve du début à la fin.
7. `function/origin/cleanup.mcfunction` : tout ce qu'il faut défaire quand l'origine est retirée.

## 9. Tester sans tricher en survie

Toutes ces commandes demandent d'être opérateur :

| Commande | Effet |
|---|---|
| `/function stlboy:debug/max` | Rang 10, Mémoires, points de compétence : tout débloqué |
| `/function stlboy:debug/reset` | remet Rang et barres à zéro |
| `/function stlboy:debug/add` | +50 Poussière |
| `/function stlboy:debug/rank_up` | +1 Rang |
| `/function stlboy:debug/trials` | menu de test des épreuves |
| `/function stlboy:debug/trial_start {id:"ring"}` | lance une épreuve sans conditions |
| `/function stlboy:debug/shrine` | fait apparaître le prochain sanctuaire devant toi |
| `/function stlboy:debug/zombies` puis `debug/hit` | deux zombies de test et un coup cosmique mesuré |
| `/function stlboy:debug/cooldowns` | remet les recharges à zéro |
| `/function stlboy:debug/reset_skills` | rend les points de l'arbre |

La liste complète est dans `docs/INDEX_FONCTIONS.md`, section `debug/`.

## 10. Pièges (appris en construisant ce pack)

- **Pas de commentaires dans un JSON.** Un `//` ou un `#` empêche le fichier de charger. Pour expliquer un power, utilise ses champs `name` et `description` (affichés en jeu) et un fichier `.md` à côté, comme ce guide.
- **Un JSON invalide disparaît en silence.** Après un `/reload`, regarde le log (`logs/latest.log`) : Apoli y écrit le fichier et la ligne en erreur.
- **Id d'une ressource dans un `apoli:multiple`** : `<power>_<clé>`. La ressource `gain` du power `stlboy:stardust` s'appelle `stlboy:stardust_gain`, pas `stlboy:gain`.
- **Un power ajouté au pack n'est pas donné aux joueurs** tant qu'il n'est pas dans la liste de l'origine (ou dans l'arbre, ou donné par `/power grant`).
- **Les macros** échouent si une variable manque dans le storage : vérifie que le `with storage` contient bien chaque `$(nom)`.
- **Multijoueur** : ne sélectionne jamais « la plus proche orbe » sans filtrer par propriétaire (`predicate=stlboy:owned`), sinon un Surfer contrôle les orbes d'un autre.
- **Nettoyer** : toute entité temporaire doit avoir un tag commun pour être supprimée au `/reload` (voir `load.mcfunction`) et à la perte de l'origine.
- **Compatibilité avec un mod facultatif** : un power qui cite un attribut d'un mod absent (ex. `thermoo:generic.frost_resistance`) ne charge pas quand ce mod est absent (erreur dans le log) : ne le mets donc pas dans la liste de l'origine. Mets ces attributs dans un power caché à part (`powers/compat_thermoo.json`, `compat_irons.json`...), donne-le par `/power grant` (`compat/grant`, une fois par joueur grâce au tag `stlboy_compat4`) et retire-le dans `origin/cleanup`. Si le mod manque, seule la commande `grant` échoue. Pour une nouvelle compat, ajoute la ligne dans `compat/grant` et passe au tag suivant (`stlboy_compat5`) dans `trial/tick`, sinon les joueurs existants ne la reçoivent jamais.
- **Température (Frostiful, Scorchful, via Thermoo)** : `environment_frost_resistance` / `environment_heat_resistance` (0 à 1) sont des **chances d'ignorer** chaque variation due au climat ; `frost_resistance` / `heat_resistance` (-10 à 10) retirent **10 % par point** aux autres sources (attaques, neige poudreuse...). Le Surfer reçoit une résistance partielle, jamais 1.
- **`deathCount`** compte les morts depuis la création du score : remets-le à 0 après l'avoir lu (`death/`).
- **Windows** : n'appelle jamais un dossier ou un fichier `con`, `aux`, `nul`, `prn` (noms réservés : git et Java ne peuvent plus l'ouvrir).
- **Fonctions vides** : près de cinquante fichiers ne contiennent qu'une ligne « Vide : ancien effet remplacé » ou « obsolète ». Ils sont gardés pour qu'un ancien appel ne casse rien ; tu peux les ignorer.

## 11. Créer ta propre origine à partir de ça

Le strict minimum, dans ton propre namespace (`monorigine`) :

1. `data/origins/origin_layers/origin.json` : `{ "replace": false, "origins": ["monorigine:monorigine"] }`
2. `data/monorigine/origins/monorigine.json` : `icon`, `impact`, `name`, `description`, `powers`.
3. Un power dans `data/monorigine/powers/` (commence par un `apoli:attribute` ou un `apoli:action_on_key_press` simple).
4. Si le power appelle une fonction : `data/monorigine/function/...mcfunction`, avec une ligne `# ...` en tête qui dit ce qu'elle fait.
5. Les textes dans ton resource pack : `assets/monorigine/lang/en_us.json`, et `"translate"` + `"fallback"` dans le datapack.
6. `/reload`, puis `/origin set @s origins:origin monorigine:monorigine` pour tester.

Ensuite, ajoute un système à la fois (une ressource, puis une touche, puis une fonction), en relisant la partie correspondante de Stellar Surfer.
