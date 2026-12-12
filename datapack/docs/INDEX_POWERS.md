# Index des powers (genere par doc_index.py, ne pas editer a la main)

132 powers dans `data/stlboy/powers/`. Nom = texte francais du resource pack (`fr_fr.json`).
Source : **origine** = liste `powers` de `origins/stellarsurfer.json` ; **arbre** = competence achetee dans `skill_trees/stellar.json` (cle `skill` du power).

## `stlboy:astral_body` — Corps astral

- visible, type `multiple`, source : origine
- description en jeu : Un corps de lumière qui apprend à survivre à chaque épreuve, et se renforce à chaque Rang. Tu respires sous l'eau. Chaque Épreuve l'endurcit : feu (Météorite), gel (Horizon), poison (Faim), wither (le Wither).
- sous-powers : `rank_2=conditioned_attribute`, `rank_4=conditioned_attribute`, `rank_6=conditioned_attribute`, `rank_8=conditioned_attribute`, `rank_10=conditioned_attribute`, `surface_pain=action_when_damage_taken`, `collide_2=modify_damage_taken`, `collide_6=modify_damage_taken`, `size=attribute`, `veil_low=modify_damage_taken`, `veil_mid=modify_damage_taken`, `veil_high=modify_damage_taken`, `parry=action_over_time`, `immune_fire=fire_immunity`, `immune_fire_dmg=invulnerability`, `immune_frost=invulnerability`, `immune_poison=effect_immunity`, `immune_breath=water_breathing`, `void_breath=modify_damage_taken`, `space_hazard=modify_damage_taken`
- appelle : `stlboy:skills/parry`, `stlboy:skills/surface_hurt`

## `stlboy:cleanup` 

- cache, type `action_on_callback`, source : origine
- appelle : `stlboy:origin/cleanup`

## `stlboy:cls_aurora` — Serment de l'Aurore

- visible, type `multiple`, source : arbre (cout 1, parent `stlboy:stellar`)
- description en jeu : Tu laisses le ciel plus lumineux que tu ne l'as trouvé. ⚙ Ouvre la classe Aurore : vitesse, esquives, magnétisme et soutien des alliés. ✦ Passif · Aube boréale : tu récupères 1 PV toutes les 5 secondes. ✦ Poussière · +1 par ennemi tué avec un autre joueur proche. ✦ Choisir une classe verrouille les …
- sous-powers : `mark=action_on_callback`, `passive=action_over_time`
- pose les tags : `stlboy_cls_aurora`

## `stlboy:cls_betelgeuse` — Serment de Bételgeuse

- visible, type `multiple`, source : arbre (cout 1, parent `stlboy:stellar`)
- description en jeu : Une géante rouge ne tombe pas. Elle enfle. ⚙ Ouvre la classe Bételgeuse : vie, épines et refus de mourir. ✦ Poussière · +2 par gros ennemi tué (40 PV et plus). ✦ Passif · Masse de géante : +4 PV max et +50 % de résistance au recul. ✦ Choisir une classe verrouille les quatre autres. Classe · Coût 1 p…
- sous-powers : `mark=action_on_callback`, `passive=attribute`
- pose les tags : `stlboy_cls_betelgeuse`

## `stlboy:cls_nebula` — Serment de la Nébuleuse

- visible, type `multiple`, source : arbre (cout 1, parent `stlboy:stellar`)
- description en jeu : Tu tisses le ciel en filets de lumière. ⚙ Ouvre la classe Nébuleuse : précision, perforation et contrôle avec le Souffle stellaire et ses Constellations. ✦ Passif · Voile nébulaire : -15 % de dégâts subis tant que tu es en l'air. ✦ Poussière · +1 par grappe d'améthyste minée (sans Toucher de soie). …
- sous-powers : `mark=action_on_callback`, `passive=modify_damage_taken`
- pose les tags : `stlboy_cls_nebula`

## `stlboy:cls_neptune` — Serment de Neptune

- visible, type `multiple`, source : arbre (cout 1, parent `stlboy:stellar`)
- description en jeu : L'espace se plie là où tu pointes. ⚙ Ouvre la classe Neptune : maîtrise du Trou noir, du Trou blanc et du Trou de ver. ✦ Passif · Espace replié : tu atteins blocs et créatures 1,5 bloc plus loin. ✦ Poussière · +1 par minerai extrait sous Y 0 (sans Toucher de soie). ✦ Choisir une classe verrouille le…
- sous-powers : `mark=action_on_callback`, `passive=attribute`
- pose les tags : `stlboy_cls_neptune`

## `stlboy:cls_sun` — Serment du Soleil

- visible, type `multiple`, source : arbre (cout 1, parent `stlboy:stellar`)
- description en jeu : Tu brûles, et tout ce qui t'approche l'apprend. ⚙ Ouvre la classe Soleil : dégâts bruts du Souffle, éruptions solaires. ✦ Passif · Cœur solaire : tes Éruptions solaires brûlent 1 s de plus. ✦ Poussière · +1 par ennemi tué le jour. ✦ Choisir une classe verrouille les quatre autres. Classe · Coût 1 pt…
- sous-powers : `mark=action_on_callback`, `passive=action_on_callback`
- pose les tags : `stlboy_cls_sun`, `stlboy_sun_heart`

## `stlboy:comet` — Impact de comète

- cache, type `multiple`, source : origine
- description en jeu : La vitesse frappe plus fort. Les murs aussi.
- sous-powers : `fast=modify_damage_dealt`, `faster=modify_damage_dealt`, `stun=resource`, `stun_tick=action_over_time`, `pinned=action_over_time`, `dazed=attribute`
- appelle : `stlboy:surf/stun_tick`

## `stlboy:compat_hazen` 

- cache, type `multiple`, source : donne par commande / autre power
- sous-powers : `p1=attribute`, `p2=attribute`, `p3=attribute`, `r1=attribute`, `r2=attribute`

## `stlboy:compat_irons` 

- cache, type `multiple`, source : donne par commande / autre power
- sous-powers : `mana1=attribute`, `mana2=attribute`, `regen=attribute`, `cdr=attribute`, `cast=attribute`

## `stlboy:compat_temp` 

- cache, type `action_over_time`, source : donne par commande / autre power
- appelle : `stlboy:compat/temp`

## `stlboy:compat_thermoo` 

- cache, type `multiple`, source : donne par commande / autre power
- sous-powers : `void_born=attribute`, `horizon=conditioned_attribute`, `meteor=conditioned_attribute`, `sun=conditioned_attribute`, `nebula=conditioned_attribute`

## `stlboy:cosmic_arms` — Cosmic Arms

- visible, type `multiple`, source : origine
- description en jeu : Your astral body does not strike — it channels. Mortal weapons slip through your fingers of light; only starlight heeds your will.
- sous-powers : `no_physical=modify_damage_dealt`, `no_ranged=prevent_item_use`

## `stlboy:cosmic_fx` — Cosmic FX

- cache, type `multiple`, source : origine
- description en jeu : Visual summons of the Stellar Surfer.
- sous-powers : `sn_flag=resource`, `sn_summon=action_over_time`, `wheel_up=action_on_scroll_wheel`, `wheel_down=action_on_scroll_wheel`, `sky_start=action_on_callback`, `magnet=action_over_time`, `offer_astral=action_on_key_press`, `offer_core=action_on_key_press`, `offer_echo=action_on_key_press`, `offer_heart=action_on_key_press`, `magnet_on=resource`, `magnet_toggle=action_on_key_press`, `move=action_over_time`, `place=action_on_key_press`, `chronicle=action_over_time`, `lock_mag=action_on_key_press`, `lock_nova=action_on_key_press`, `trial_run=action_over_time`, `death_watch=action_over_time`, `journal_key=action_on_key_press`, `memory_tick=action_over_time`
- pose les tags : `stlboy_orb`, `stlboy_vsn`
- appelle : `stlboy:death/lose`, `stlboy:fx/depart`, `stlboy:journal/prep`, `stlboy:magnet/tick`, `stlboy:memory/tick`, `stlboy:offer/astral`, `stlboy:offer/core`, `stlboy:offer/echo`, `stlboy:offer/heart`, `stlboy:orb/wheel_down`, `stlboy:orb/wheel_up`, `stlboy:skills/move_tick`, `stlboy:skills/place`, `stlboy:trial/run`, `stlboy:trial/tick`

## `stlboy:cosmic_strength_fx` — Cosmic Strength

- cache, type `multiple`, source : donne par commande / autre power
- description en jeu : Cosmic damage +30%; cosmic effects one level stronger and 50% longer.
- sous-powers : `mark=action_on_callback`, `glow=action_over_time`
- pose les tags : `stlboy_cstr`

## `stlboy:dialogs` — Dialogue des sanctuaires

- cache, type `multiple`, source : origine
- description en jeu : Les sanctuaires demandent avant de lancer une épreuve.
- sous-powers : `altar=gui`, `opener=action_over_time`
- appelle : `stlboy:dlg/go`

## `stlboy:dust_sources` — Stardust Sources

- cache, type `multiple`, source : origine
- sous-powers : `ore=action_on_block_break`, `amethyst=action_on_block_break`, `debris=action_on_block_break`, `kill=action_on_kill`, `neptune_deep=action_on_block_break`, `nebula_geode=action_on_block_break`
- appelle : `stlboy:dust/kill_hp`

## `stlboy:firmament` — Étoiles du Firmament

- visible, type `multiple`, source : origine
- description en jeu : Au-delà du Rang 10 et des 25 000 de Poussière, chaque tranche de 2 500 allume une étoile à toi dans le Firmament (12 au plus). Chacune : +1,5 % de dégâts cosmiques.
- sous-powers : `glow=resource`, `stars=resource`, `light=action_over_time`, `power=modify_damage_dealt`
- appelle : `stlboy:firmament/star`

## `stlboy:flight` — Surf céleste

- visible, type `multiple`, source : origine
- description en jeu : Là où d'autres battent des ailes, tu surfes. Tu chevauches une étoile filante : plonge pour voler sa vitesse au vent, remonte pour la dépenser, et penche-toi dans de longs dérapages qui crépitent de bleu, d'orange puis de violet avant d'éclater en boost. Chaque virage laisse un sillage de lumière qu…
- sous-powers : `armed=resource`, `level=resource`, `boost_cd=resource`, `ready_age=resource`, `combo=resource`, `relaunch=resource`, `clock=action_over_time`, `land=action_over_time`, `starving=action_over_time`, `swim=action_over_time`, `upkeep=action_over_time`, `trail=action_over_time`, `fov_swim=modify_fov`, `hunt_lock=action_over_time`, `sprint=action_on_key_press`, `swim_speed_lock=attribute`, `wind_slow=action_over_time`, `wind_mid=action_over_time`, `wind_fast=action_over_time`, `wave=resource`, `wave_fx=action_over_time`, `zenith_trail=action_over_time`, `fig_surf=action_over_time`, `vx=resource`, `vy=resource`, `vz=resource`, `vinit=resource`, `drift=resource`, `dcharge=resource`, `dtier=resource`, `lastyaw=resource`, `momentum=action_over_time`, `yaw_mem=action_over_time`, `vreset=action_over_time`, `dslip=resource`, `hdg=resource`, `ddir=resource`, `slip=resource`, `vmul=resource`, `dedge=resource`, `no_elytra=prevent_elytra_flight`, `surf_pose=pose`, `bump=action_over_time`
- appelle : `stlboy:fx/boost/1`, `stlboy:fx/boost/2`, `stlboy:fx/boost/3`, `stlboy:fx/boost/4`, `stlboy:fx/boost/5`, `stlboy:fx/boost/6`, `stlboy:mp/trail`, `stlboy:surf/bump`, `stlboy:surf/land`, `stlboy:surf/wall_reset`

## `stlboy:float` — Dérive Astrale

- visible, type `multiple`, source : origine
- description en jeu : Le ciel ne te retient pas — il te berce. Libéré du poids des mondes, tu dérives où ta volonté pointe, léger comme de la poussière d'étoile suspendue entre deux constellations.
- sous-powers : `float=attribute`, `motion_probe=action_over_time`, `tap_left=resource`, `tap_right=resource`, `tap_back=resource`, `tap_sneak=resource`, `iframe=resource`, `roll_fx=resource`, `dodge_cd=resource`, `clock=action_over_time`, `dodge_left=action_on_key_press`, `dodge_right=action_on_key_press`, `dodge_back=action_on_key_press`, `fov_roll=modify_fov`, `perfect_dodge=modify_damage_taken`, `anchor=action_on_key_press`, `move_forward=action_on_key_press`, `move_back=action_on_key_press`, `move_left=action_on_key_press`, `move_right=action_on_key_press`, `move_up=action_on_key_press`, `move_down=action_on_key_press`, `vertical_drag=action_over_time`, `airtime=resource`, `impact=action_over_time`, `stabilize=resource`, `reconnect=action_on_callback`, `stabilize_tick=action_over_time`, `drift_hum=action_over_time`, `idle_hum=action_over_time`, `dodge_ready=resource`, `dodge_ready_tick=action_over_time`, `lift=resource`, `lift_tick=action_over_time`, `tap_up=resource`, `dodge_up=action_on_key_press`
- appelle : `stlboy:float/lift_up`, `stlboy:skills/dodge_up_fx`

## `stlboy:float_rank` — Rising Light

- cache, type `multiple`, source : origine
- description en jeu : Free float speed grows with Rank.
- sous-powers : `fwd=action_on_key_press`, `back=action_on_key_press`, `left=action_on_key_press`, `right=action_on_key_press`, `up=action_on_key_press`, `down=action_on_key_press`

## `stlboy:focus` 

- cache, type `multiple`, source : donne par commande / autre power
- sous-powers : `nebula=attribute`, `nebula_fall=attribute`, `sun=modify_damage_dealt`, `neptune_reach=attribute`, `neptune_block=attribute`, `aurora=action_over_time`, `betelgeuse=modify_damage_dealt`, `nebula_cost=attribute`, `sun_cost=modify_damage_dealt`, `neptune_cost=attribute`, `aurora_cost=attribute`, `betelgeuse_cost=modify_damage_taken`

## `stlboy:focus_hazen` 

- cache, type `multiple`, source : donne par commande / autre power
- sous-powers : `nebula_shadow=attribute`, `nebula_shadow_cls=attribute`, `sun_radiance=attribute`, `sun_radiance_cls=attribute`, `neptune_cosmic=attribute`, `neptune_cosmic_cls=attribute`

## `stlboy:focus_irons` 

- cache, type `multiple`, source : donne par commande / autre power
- sous-powers : `nebula_eldritch=attribute`, `nebula_eldritch_cls=attribute`, `nebula_ender=attribute`, `nebula_ender_cls=attribute`, `nebula_cast_time=attribute`, `nebula_cast_time_cls=attribute`, `sun_fire=attribute`, `sun_fire_cls=attribute`, `sun_holy=attribute`, `sun_holy_cls=attribute`, `neptune_ender=attribute`, `neptune_ender_cls=attribute`, `neptune_ice=attribute`, `neptune_ice_cls=attribute`, `aurora_lightning=attribute`, `aurora_lightning_cls=attribute`, `aurora_nature=attribute`, `aurora_nature_cls=attribute`, `aurora_holy=attribute`, `aurora_holy_cls=attribute`, `betelgeuse_blood=attribute`, `betelgeuse_blood_cls=attribute`, `betelgeuse_evocation=attribute`, `betelgeuse_evocation_cls=attribute`, `sun_day=attribute`, `neptune_cdr=attribute`, `betelgeuse_low=attribute`, `nebula_ground=attribute`, `aurora_run=attribute`

## `stlboy:grace` — Firmament's Grace

- visible, type `multiple`, source : origine
- description en jeu : The stars watch over you as one of their own. Beneath their gaze your hands grow quick; but deep in the bowels of the earth, far from their light, your glow dims and dies.
- sous-powers : `gauge=resource`, `end_gain=action_over_time`, `nether_drain=action_over_time`, `day_gain=action_over_time`, `night_gain=action_over_time`, `sky_recover=action_over_time`, `abyss_drain=action_over_time`, `veiled_decay=action_over_time`, `veiled_recover=action_over_time`, `fx_end_mid=action_over_time`, `fx_end_high=action_over_time`, `fx_night_high=action_over_time`, `fx_day_high=action_over_time`, `fx_low=action_over_time`, `fx_fatigue_mid=action_over_time`, `fx_fatigue_high=action_over_time`, `dark_ward=effect_immunity`, `starglow=action_over_time`
- appelle : `stlboy:grace/glow`

## `stlboy:graviton` — Graviton

- visible, type `multiple`, source : origine
- description en jeu : La gravité n'est pas une loi pour toi — c'est un langage. Le butin revient doucement à toi, les projectiles se retournent contre leurs tireurs, et quand les étoiles t'enseignent leurs secrets, tu parles en singularités et en novas.
- sous-powers : `held=resource`, `mode=resource`, `cat=resource`, `nova_cd=resource`, `reach_0=attribute`, `reach_1=attribute`, `reach_2=attribute`, `reach_3=attribute`, `reach_4=attribute`, `reach_5=attribute`, `reach_6=attribute`, `reach_7=attribute`, `reach_8=attribute`, `reach_9=attribute`, `reach_10=attribute`, `reach_11=attribute`, `reach_12=attribute`, `reach_13=attribute`, `reach_14=attribute`, `reach_15=attribute`, `reach_16=attribute`, `reach_17=attribute`, `reach_18=attribute`, `reach_19=attribute`, `reach_20=attribute`, `air_mining=modify_break_speed`, `mark=action_over_time`, `core=action_over_time`, `impacts=action_over_time`, `well_cd=resource`, `sn_cd=resource`, `nheld=resource`, `nmode=resource`, `well_ready=resource`, `nova_ready=resource`, `sn_ready=resource`, `ready_gauges=action_over_time`, `well_life=resource`, `nova_life=resource`, `sn_life=resource`, `hud_sync=action_over_time`, `rank8_recharge=action_over_time`, `zenith=resource`, `zenith_tick=action_over_time`
- pose les tags : `stlboy_orb`, `stlboy_orb_nova`, `stlboy_orb_weak`, `stlboy_orb_well`, `stlboy_surfer`
- appelle : `stlboy:hud/sync`, `stlboy:orb/init`, `stlboy:orb/release_nova`, `stlboy:orb/release_well`, `stlboy:orb/sn_tick`, `stlboy:orb/steer_nova`, `stlboy:orb/steer_well`, `stlboy:orb/supernova`

## `stlboy:hud` — Sceau céleste

- visible, type `multiple`, source : origine
- description en jeu : 1 Arc de Rang · 2 Sceaux : Trou noir, Trou blanc, Trou de ver, Aimant (terne = en recharge) · 3 Grâce · 4 Cœur du Sceau · 5 Éclats d'étoile · 6 Traque. Au curseur : les étoiles de constellation et l'anneau de recharge du Souffle.
- sous-powers : `lx=resource`, `ly=resource`, `rx=resource`, `ry=resource`, `side=resource`, `anim=resource`, `fxq=resource`, `glow=resource`, `fx=resource`, `cr=resource`, `cg=resource`, `cb=resource`, `alt=resource`, `min=resource`, `wake=action_over_time`, `settings=action_over_time`, `sigil=overlay`
- appelle : `stlboy:hud/tick`

## `stlboy:hunted` — Hunted

- visible, type `multiple`, source : origine
- description en jeu : Strike a star and all of creation turns its gaze upon it. Wounded, your glow betrays you: the world closes in, and every shaft loosed your way finds its path to your heart.
- sous-powers : `timer=resource`, `pull=resource`, `on_hit_player=self_action_on_hit`, `when_hit_player=self_action_when_hit`, `when_hit_mob=self_action_when_hit`, `tick=action_over_time`, `half_forward=action_on_key_press`, `half_back=action_on_key_press`, `half_left=action_on_key_press`, `half_right=action_on_key_press`, `glow=action_over_time`, `clear_end=action_over_time`, `projectile_magnet=action_over_time`, `chance=action_over_time`
- appelle : `stlboy:cls/bet_hunt`, `stlboy:hunt/chance`

## `stlboy:journal_gui` — Journal d'Aster

- cache, type `multiple`, source : origine
- description en jeu : Ton journal, dans sa propre fenêtre.
- sous-powers : `anim=resource`, `np=resource`, `nt=resource`, `sp=resource`, `welcome=action_over_time`, `anim_tick=action_over_time`, `menu=gui`
- appelle : `stlboy:journal/open`, `stlboy:journal/welcome`, `stlboy:path/open`, `stlboy:shrine/cycle`

## `stlboy:memories` 

- cache, type `multiple`, source : origine
- sous-powers : `m_ring=attribute`, `m_meteor=attribute`, `m_constellation=attribute`, `m_motes=attribute`, `m_echo=attribute`, `m_horizon=attribute`, `m_wither=attribute`, `m_supernova=attribute`, `m_dragon=attribute`

## `stlboy:memory_guard` 

- cache, type `multiple`, source : origine
- sous-powers : `mirror_proj=modify_damage_taken`, `mirror_magic=modify_damage_taken`, `sn_magic=modify_damage_taken`

## `stlboy:mp` 

- cache, type `multiple`, source : origine
- sous-powers : `sid=resource`

## `stlboy:orb_nova` — White Hole

- cache, type `multiple`, source : donne par commande / autre power
- description en jeu : Repels everything from its heart.
- sous-powers : `drift=action_over_time`, `look=action_over_time`, `pulse_tick=action_over_time`, `age=resource`, `age_tick=action_over_time`, `dying=resource`, `dying_tick=action_over_time`, `push_0=action_over_time`, `push_1=action_over_time`, `push_2=action_over_time`, `knockback_0=action_over_time`, `knockback_1=action_over_time`, `knockback_2=action_over_time`
- appelle : `stlboy:fx/nova`, `stlboy:orb/free_tick`, `stlboy:orb/nova_tick_pulse`, `stlboy:orb/wh_fling`, `stlboy:orb/wh_touch`

## `stlboy:orb_sn` — Wormhole

- cache, type `multiple`, source : donne par commande / autre power
- description en jeu : A dying star, frozen at the moment it bursts.
- sous-powers : `age=resource`, `age_tick=action_over_time`, `anchor=action_over_time`, `dying=resource`, `dying_tick=action_over_time`
- appelle : `stlboy:fx/depart`

## `stlboy:orb_strike` — Orb Strike

- cache, type `action_on_key_press`, source : origine
- description en jeu : Hit a Black Hole, a White Hole or a Wormhole: it flies like a missile until it hits a wall.
- appelle : `stlboy:orb/strike`

## `stlboy:orb_well` — Black Hole

- cache, type `multiple`, source : donne par commande / autre power
- description en jeu : Pulls everything into its heart.
- sous-powers : `drift=action_over_time`, `look=action_over_time`, `pulse_tick=action_over_time`, `age=resource`, `age_tick=action_over_time`, `dying=resource`, `dying_tick=action_over_time`, `pull_0=action_over_time`, `pull_1=action_over_time`, `pull_2=action_over_time`, `pull_0_force=action_over_time`, `pull_0_wide=action_over_time`, `pull_1_force=action_over_time`, `pull_1_wide=action_over_time`, `pull_2_force=action_over_time`, `pull_2_wide=action_over_time`
- appelle : `stlboy:fx/well`, `stlboy:orb/free_tick`, `stlboy:orb/well_tick_pulse`

## `stlboy:pack_difficulty` — Harsher Sky

- cache, type `multiple`, source : origine
- description en jeu : Bonus health in hard modpacks.
- sous-powers : `hp1=conditioned_attribute`, `hp2=conditioned_attribute`, `hp3=conditioned_attribute`

## `stlboy:path_gui` — Voie stellaire

- cache, type `multiple`, source : origine
- description en jeu : Ta constellation de compétences, dans sa propre fenêtre.
- sous-powers : `sp=resource`, `anim=resource`, `burst=resource`, `bn=resource`, `anim_tick=action_over_time`, `burst_tick=action_over_time`, `s_cls_aurora=resource`, `s_cls_betelgeuse=resource`, `s_cls_nebula=resource`, `s_cls_neptune=resource`, `s_cls_sun=resource`, `s_sk_absorb=resource`, `s_sk_aur_ring=resource`, `s_sk_aur_style_comet=resource`, `s_sk_aur_style_halo=resource`, `s_sk_bet_last=resource`, `s_sk_bet_mass=resource`, `s_sk_bet_shadow=resource`, `s_sk_bet_thorns=resource`, `s_sk_boss_bane=resource`, `s_sk_boss_fracture=resource`, `s_sk_infinity=resource`, `s_sk_mag_fast=resource`, `s_sk_mag_reach=resource`, `s_sk_mag_xp=resource`, `s_sk_move=resource`, `s_sk_move_dodge2=resource`, `s_sk_move_ghost=resource`, `s_sk_move_jet=resource`, `s_sk_move_nroll=resource`, `s_sk_move_veil=resource`, `s_sk_move_wake=resource`, `s_sk_neb_guide=resource`, `s_sk_neb_skymap=resource`, `s_sk_neb_style_hunt=resource`, `s_sk_neb_style_weave=resource`, `s_sk_nep_bridge=resource`, `s_sk_nep_ferry=resource`, `s_sk_nep_style_fount=resource`, `s_sk_nep_style_well=resource`, `s_sk_nep_void=resource`, `s_sk_nova_crash=resource`, `s_sk_nova_crash2=resource`, `s_sk_nova_stun=resource`, `s_sk_orb_dense=resource`, `s_sk_orb_devour=resource`, `s_sk_orb_linger=resource`, `s_sk_orb_wide=resource`, `s_sk_ray=resource`, `s_sk_ray_bind=resource`, `s_sk_ray_deadeye=resource`, `s_sk_ray_edge1=resource`, `s_sk_ray_edge2=resource`, `s_sk_ray_edge3=resource`, `s_sk_ray_far=resource`, `s_sk_ray_focus=resource`, `s_sk_ray_pen2=resource`, `s_sk_ray_rain=resource`, `s_sk_ray_recoil=resource`, `s_sk_ray_thick=resource`, `s_sk_ray_ward=resource`, `s_sk_ray_wide=resource`, `s_sk_self=resource`, `s_sk_self_guard=resource`, `s_sk_self_hunter=resource`, `s_sk_self_skin=resource`, `s_sk_self_stride=resource`, `s_sk_self_vit2=resource`, `s_sk_self_ward=resource`, `s_sk_speed1=resource`, `s_sk_speed2=resource`, `s_sk_speed3=resource`, `s_sk_sun_comb=resource`, `s_sk_sun_corona2=resource`, `s_sk_sun_crown=resource`, `s_sk_sun_heat=resource`, `s_sk_sun_heat2=resource`, `s_sk_sun_nova=resource`, `s_sk_sun_photo=resource`, `s_sk_sun_style_photo=resource`, `s_sk_sun_style_pyre=resource`, `s_sk_sun_warm=resource`, `s_sk_tide=resource`, `s_sk_ult_flare=resource`, `s_sk_ult_harvest=resource`, `s_sk_ult_light=resource`, `s_sk_ult_neutron=resource`, `states=action_over_time`, `m0=gui`, `m1=gui`, `m2=gui`, `m3=gui`, `m4=gui`, `m5=gui`, `caps=gui`
- appelle : `stlboy:journal/prep`, `stlboy:path/buy`, `stlboy:path/deny`, `stlboy:path/turn`

## `stlboy:ray` — Stellar Ray

- cache, type `multiple`, source : origine
- sous-powers : `len=resource`, `cast=action_over_time`
- pose les tags : `stlboy_rc`
- appelle : `stlboy:breath/ray_post`, `stlboy:breath/ray_prep`

## `stlboy:repul` — Earthly Repulsion

- visible, type `multiple`, source : origine
- description en jeu : The earth rejects you like a foreign body. Every touch of matter sets your essence ringing with a painful dissonance — and the longer you linger, the deeper it tears.
- sous-powers : `timer=resource`, `tick_timer=action_over_time`, `weakening=action_over_time`, `feedback_particles=action_over_time`, `feedback_sound=action_over_time`, `feedback_alarm=action_over_time`, `pulse=resource`

## `stlboy:reward` — Récompense d'Aster

- cache, type `multiple`, source : origine
- description en jeu : Après une épreuve, choisis entre un présent et plus de Poussière d'étoile.
- sous-powers : `gift=resource`, `dust=resource`, `wait=resource`, `count=action_over_time`, `menu=gui`
- appelle : `stlboy:reward/take_dust`, `stlboy:reward/take_gift`

## `stlboy:shard` — Éclats d'étoile

- visible, type `multiple`, source : origine
- description en jeu : Toutes les étoiles n'ont pas besoin d'un long souffle. Certaines se lancent.
- sous-powers : `charges=resource`, `cast=action_on_key_press`, `regen=action_over_time`, `regen_rain=action_over_time`, `fly=action_over_time`, `regen_r10=action_over_time`, `chan=resource`, `rate=resource`, `fire=resource`, `aim_block=resource`, `aim=action_over_time`, `stream=action_over_time`, `stream_end=action_over_time`
- appelle : `stlboy:shard/aim`, `stlboy:shard/cast`, `stlboy:shard/step`, `stlboy:shard/stream`

## `stlboy:sk_absorb` — Festin de Matière

- visible, type `multiple`, source : arbre (cout 1, parent `stlboy:sk_nep_style_well`)
- description en jeu : Le puits ne fait pas qu'attirer — il dévore, et ce qu'il dévore retombe entre tes mains. ⚙ Le butin à 1,3 bloc du cœur d'un Trou noir est téléporté jusqu'à toi. Commun · Neptune · ◆ Puits gravitationnel · Coût 1 pt · Rang 3+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_absorb`

## `stlboy:sk_anchor` — Ancre Aérienne

- cache, type `multiple`, source : origine
- description en jeu : Même le ciel peut servir de fondation, pour qui est assez têtu. ⚙ V : pose le bloc tenu dans le vide, là où tu regardes. Peu commun · Aurore · Coût 2 pts · Rang 3+
- sous-powers : `mark=action_over_time`
- pose les tags : `stlboy_sk_anchor`

## `stlboy:sk_aur_ring` — Anneau d'aurore

- visible, type `multiple`, source : arbre (cout 5, parent `stlboy:sk_mag_reach`)
- description en jeu : L'aurore soigne ce qu'elle touche. ⚙ Les alliés à 8 blocs reçoivent Régénération I, renouvelée toutes les 2 s. Légendaire · Aurore · ◆ Halo · Coût 5 pts · Rang 8+ · Exclut Moisson stellaire
- sous-powers : `aura=action_over_time`
- appelle : `stlboy:cls/aurora_ring`

## `stlboy:sk_aur_style_comet` — Comète

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_move`)
- description en jeu : Une comète n'attend pas que le ciel se dégage. ⚙ ◆ Style : la voie de la vitesse et de l'esquive. Vitesse +5 %. Ouvre la vitesse de surf, les esquives et Vitesse lumière. Peu commun · Aurore · Coût 2 pts · Rang 3+ · Exclut Halo
- sous-powers : `mark=action_on_callback`, `attrs=attribute`
- pose les tags : `stlboy_style_comet`

## `stlboy:sk_aur_style_halo` — Halo

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_mag_xp`)
- description en jeu : L'aurore est une lumière qui se partage. ⚙ ◆ Style : la voie du soutien. Les autres joueurs à 6 blocs reçoivent Vitesse I. Ouvre la lignée de l'aimant, l'Anneau d'aurore et la Moisson stellaire. Peu commun · Aurore · Coût 2 pts · Rang 3+ · Exclut Comète
- sous-powers : `mark=action_on_callback`, `aura=action_over_time`
- pose les tags : `stlboy_style_halo`
- appelle : `stlboy:team/aur_halo`

## `stlboy:sk_bet_last` — Dernier souffle

- visible, type `multiple`, source : arbre (cout 5, parent `stlboy:sk_bet_thorns`)
- description en jeu : Une géante rouge refuse de mourir. ⚙ Un coup fatal est annulé : Régénération III, Absorption II, Résistance III. Une fois toutes les 8 minutes. Légendaire · Bételgeuse · ◆ Chasseur · Coût 5 pts · Rang 8+
- sous-powers : `cd=resource`, `cool=action_over_time`, `save=prevent_death`
- appelle : `stlboy:cls/bet_last`

## `stlboy:sk_bet_mass` — Masse critique

- visible, type `multiple`, source : arbre (cout 3, parent `stlboy:sk_self_guard`)
- description en jeu : Trop lourde pour être déplacée. ⚙ Résistance au recul +15 %. Rare · Bételgeuse · ◆ Gardien · Coût 3 pts · Rang 4+
- sous-powers : `attrs=attribute`

## `stlboy:sk_bet_shadow` — Ombre du géant

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:cls_betelgeuse`)
- description en jeu : Derrière une géante rouge, les ténèbres ne t'atteignent pas. ⚙ ✚ Équipe : les autres joueurs à 5 blocs reçoivent Résistance I. Peu commun · Bételgeuse · Coût 2 pts · Rang 5+
- sous-powers : `aura=action_over_time`
- appelle : `stlboy:team/bet_shadow`

## `stlboy:sk_bet_thorns` — Épines stellaires

- visible, type `multiple`, source : arbre (cout 4, parent `stlboy:sk_self_hunter`)
- description en jeu : Toucher une étoile géante brûle la main. ⚙ Qui te frappe subit 2 dégâts d'épines. Épique · Bételgeuse · ◆ Chasseur · Coût 4 pts · Rang 6+
- sous-powers : `thorns=action_when_hit`

## `stlboy:sk_boss_bane` — Fléau de l'Horizon

- visible, type `multiple`, source : arbre (cout 5, parent `stlboy:sk_absorb`)
- description en jeu : L'horizon ne demande pas ce que tu es. ⚙ Les boss près du cœur de ton Trou noir ou dans ton Trou blanc perdent 0,5 % de leurs PV max par pulsation, plafonné à 16 (8 ♥). Légendaire · Neptune · ◆ Puits gravitationnel · Coût 5 pts · Rang 8+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_bane`

## `stlboy:sk_boss_fracture` — Brise-Étoile

- visible, type `multiple`, source : arbre (cout 4, parent `stlboy:sk_ray_far`)
- description en jeu : Les géants ne sont que des étoiles qui ont oublié de tomber. ⚙ Les Constellations sur un boss infligent +2 % de ses PV max, plafonné à 60 (30 ♥). Épique · Nébuleuse · ◆ Chasseresse · Coût 4 pts · Rang 6+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_fracture`

## `stlboy:sk_infinity` — Distance infinie

- visible, type `multiple`, source : arbre (cout 5, parent `stlboy:sk_nova_stun`)
- description en jeu : Entre toi et eux, l'espace ne finit jamais. ⚙ Quand un projectile ennemi ou un monstre approche, l'espace se plie pendant 4 s : les projectiles s'arrêtent en l'air, les monstres rampent, tu subis 40 % de dégâts en moins. Recharge 35 s, coûte un peu de faim. Légendaire · Neptune · ◆ Fontaine blanche …
- sous-powers : `mark=action_on_callback`, `tick=action_over_time`
- pose les tags : `stlboy_sk_inf`
- appelle : `stlboy:skills/infinity`

## `stlboy:sk_mag` — Magnétisme Stellaire

- cache, type `multiple`, source : origine
- description en jeu : Les petites choses tombent vers toi, comme les lunes vers les mondes. ⚙ Aimant à objets (Tab l'active). Rayon 3,4 blocs + 0,4 par Rang. +1 bloc de portée. Coût 1 pt · Rang 1+
- sous-powers : `mark=action_over_time`
- pose les tags : `stlboy_sk_mag`

## `stlboy:sk_mag_fast` — Lentille Gravitationnelle

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_aur_style_halo`)
- description en jeu : La gravité apprend à se presser. ⚙ Vitesse de l'aimant ×2 (base 0,20 + 0,02 par Rang bloc/tick). Peu commun · Aurore · ◆ Halo · Coût 2 pts · Rang 3+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_mfast`

## `stlboy:sk_mag_reach` — Bras de marée

- visible, type `multiple`, source : arbre (cout 4, parent `stlboy:sk_mag_fast`)
- description en jeu : Ton attraction porte un peu plus loin. ⚙ Portée +0,5 bloc (blocs et entités). Épique · Aurore · ◆ Halo · Coût 4 pts · Rang 6+
- sous-powers : `mark=action_on_callback`, `attrs=attribute`

## `stlboy:sk_mag_xp` — Moisson de lumière

- visible, type `multiple`, source : arbre (cout 1, parent `stlboy:cls_aurora`)
- description en jeu : Même l'éclat des vaincus te revient. ⚙ Les orbes d'expérience à 10 blocs volent vers toi. Commun · Aurore · Coût 1 pt · Rang 1+
- sous-powers : `mark=action_on_callback`, `pull=action_over_time`
- pose les tags : `stlboy_sk_magxp`

## `stlboy:sk_move` — Sillage

- visible, type `multiple`, source : arbre (cout 1, parent `stlboy:cls_aurora`)
- description en jeu : L'air apprend ta forme. ⚙ Recharge de l'esquive ×2 plus rapide. Commun · Aurore · Coût 1 pt · Rang 1+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_dodge`, `stlboy_sk_mv`

## `stlboy:sk_move_dodge2` — Sillage II

- visible, type `multiple`, source : arbre (cout 3, parent `stlboy:sk_aur_style_comet`)
- description en jeu : Encore plus vite ; le ciel cesse de compter. ⚙ Recharge de l'esquive ×3 au total. Rare · Aurore · ◆ Comète · Coût 3 pts · Rang 4+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_dodge2`, `stlboy_sk_mv`

## `stlboy:sk_move_ghost` — Pas Fantôme

- visible, type `multiple`, source : arbre (cout 4, parent `stlboy:sk_move_dodge2`)
- description en jeu : Disparais avant que le coup n'arrive. ⚙ Chaque esquive : Invisibilité et Vitesse II pendant 3 s. Les monstres à 24 blocs perdent ta trace et s'en prennent à l'image rémanente que tu laisses. Épique · Aurore · ◆ Comète · Coût 4 pts · Rang 6+ · Exclut Roulade Nova
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_ghost`, `stlboy_sk_mv`

## `stlboy:sk_move_jet` — Postcombustion

- visible, type `multiple`, source : arbre (cout 1, parent `stlboy:cls_aurora`)
- description en jeu : Un peu plus de feu dans ton dos. ⚙ Recharge du boost de vol ×2 plus rapide. Commun · Aurore · Coût 1 pt · Rang 1+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_boost`, `stlboy_sk_mv`

## `stlboy:sk_move_nroll` — Roulade Nova

- visible, type `multiple`, source : arbre (cout 4, parent `stlboy:sk_move_dodge2`)
- description en jeu : Laisse une blessure de lumière là où tu étais. ⚙ Chaque esquive : 5 dégâts cosmiques (2,5 ♥) et Lenteur II 2 s aux ennemis à 3,5 blocs. Épique · Aurore · ◆ Comète · Coût 4 pts · Rang 6+ · Exclut Pas Fantôme
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_mv`, `stlboy_sk_nroll`

## `stlboy:sk_move_veil` — Voile Stellaire

- visible, type `multiple`, source : arbre (cout 3, parent `stlboy:sk_tide`)
- description en jeu : Nage enveloppé de ta propre nuit. ⚙ Pendant le surf : Résistance I (renouvelée toutes les 0,2 s). Rare · Aurore · Coût 3 pts · Rang 4+ · Exclut Sillage de Comète
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_mv`, `stlboy_sk_veil`

## `stlboy:sk_move_wake` — Sillage de Comète

- visible, type `multiple`, source : arbre (cout 3, parent `stlboy:sk_tide`)
- description en jeu : Tout ce que tu croises se souvient de toi. ⚙ Pendant le surf : les ennemis à 3 blocs subissent 2 dégâts cosmiques toutes les 0,2 s. Rare · Aurore · Coût 3 pts · Rang 4+ · Exclut Voile Stellaire
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_mv`, `stlboy_sk_wake`

## `stlboy:sk_neb_guide` — Étoiles guides

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:cls_nebula`)
- description en jeu : Trace la carte, et laisse-les la suivre. ⚙ ✚ Équipe : chaque Constellation achevée donne aux autres joueurs à 12 blocs Force I pendant 5 s. Peu commun · Nébuleuse · Coût 2 pts · Rang 5+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_guide`

## `stlboy:sk_neb_skymap` — Carte du ciel

- visible, type `multiple`, source : arbre (cout 6, parent `stlboy:sk_ray_bind`)
- description en jeu : Chaque constellation fait partie d'une carte plus grande. ⚙ Une Constellation achevée se relie aux 2 ennemis les plus proches à 6 blocs : 4 dégâts cosmiques chacun. Mythique · Nébuleuse · ◆ Tisseuse · Coût 6 pts · Rang 9+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_skymap`

## `stlboy:sk_neb_style_hunt` — Chasseresse

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_ray`)
- description en jeu : La nuit est vaste. Ton regard l'est plus encore. ⚙ ◆ Style : la voie de la précision. Portée du Souffle +15 %. Ouvre Longue-vue, Œil mortel et Pluie d'étoiles. Peu commun · Nébuleuse · Coût 2 pts · Rang 3+ · Exclut Tisseuse
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_rng1`, `stlboy_style_hunt`

## `stlboy:sk_neb_style_weave` — Tisseuse

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_ray`)
- description en jeu : Chaque fil que tu lances retient quelque chose. ⚙ ◆ Style : la voie du contrôle. Le Souffle transperce +1 ennemi. Ouvre Lumière liante, Rayon large et Carte du ciel. Peu commun · Nébuleuse · Coût 2 pts · Rang 3+ · Exclut Chasseresse
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_pen3`, `stlboy_style_weave`

## `stlboy:sk_nep_bridge` — Pont permanent

- visible, type `multiple`, source : arbre (cout 6, parent `stlboy:sk_nep_void`)
- description en jeu : Le pont entre deux ciels reste ouvert. ⚙ Ton Trou de ver dure 50 % plus longtemps (sa recharge grandit avec). Mythique · Neptune · ◆ Fontaine blanche · Coût 6 pts · Rang 9+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_bridge`

## `stlboy:sk_nep_ferry` — Passeur

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:cls_neptune`)
- description en jeu : Personne ne reste du mauvais côté du ciel. ⚙ ✚ Équipe : ton Trou de ver emporte aussi les autres joueurs à 10 blocs qui sont accroupis. Peu commun · Neptune · Coût 2 pts · Rang 5+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_ferry`

## `stlboy:sk_nep_style_fount` — Fontaine blanche

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:cls_neptune`)
- description en jeu : Ce que le vide avale, tu le rends avec force. ⚙ ◆ Style : la voie du Trou blanc et du Trou de ver. Le Trou blanc se recharge 25 % plus vite. Ouvre les impacts, l'étourdissement, Distance infinie et le Trou de ver. Peu commun · Neptune · Coût 2 pts · Rang 3+ · Exclut Puits gravitationnel
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_style_fount`

## `stlboy:sk_nep_style_well` — Puits gravitationnel

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:cls_neptune`)
- description en jeu : Tout tombe. Toi, tu choisis où. ⚙ ◆ Style : la voie du Trou noir. Le Trou noir se recharge 25 % plus vite. Ouvre Absorption, les modelages d'orbe et Fléau des titans. Peu commun · Neptune · Coût 2 pts · Rang 3+ · Exclut Fontaine blanche
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_style_well`

## `stlboy:sk_nep_void` — Horizon des événements

- visible, type `multiple`, source : arbre (cout 3, parent `stlboy:sk_nova_stun`)
- description en jeu : Ce qui entre ne revient pas. ⚙ Les projectiles et les sorts (Iron's Spells, Hazen n Stuff, Ars Nouveau) qui entrent dans ton Trou de ver sont engloutis. Les armes lancées (tridents…) tombent au sol, et les tirs des autres Surfers passent. Rare · Neptune · ◆ Fontaine blanche · Coût 3 pts · Rang 7+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_wvoid`

## `stlboy:sk_nova` — Trou blanc

- cache, type `multiple`, source : origine
- description en jeu : L'opposé de la faim : un refus lumineux qui repousse le monde. ⚙ Maintiens C : invoque et dirige un Trou blanc. Repousse les ennemis, renvoie les projectiles. ⚙ Vit 10 s, recharge 20 s. La poussée grandit avec le Rang. Coût 2 pts · Rang 5+
- sous-powers : `mark=action_over_time`
- pose les tags : `stlboy_sk_nova`

## `stlboy:sk_nova_crash` — Choc gravitationnel

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_nep_style_fount`)
- description en jeu : Ce que le Trou blanc rejette, le monde le rattrape. ⚙ Les ennemis éjectés par ton Trou blanc prennent 2 / 4 / 6 dégâts en percutant un mur, selon la vitesse. Peu commun · Neptune · ◆ Fontaine blanche · Coût 2 pts · Rang 5+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_crash`

## `stlboy:sk_nova_crash2` — Écrasement de marée

- visible, type `multiple`, source : arbre (cout 4, parent `stlboy:sk_nova_crash`)
- description en jeu : La marée ne pousse pas. Elle brise. ⚙ Les chocs contre les murs du Trou blanc font ×1,4 dégâts (2 / 5 / 8). Épique · Neptune · ◆ Fontaine blanche · Coût 4 pts · Rang 7+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_crash2`

## `stlboy:sk_nova_stun` — Déflexion

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_nep_style_fount`)
- description en jeu : Ce que le trou blanc recrache ne revient jamais pareil. ⚙ Les projectiles qui entrent dans ton Trou blanc sont renvoyés plus vite vers leur tireur, et comptent désormais comme tiens. Peu commun · Neptune · ◆ Fontaine blanche · Coût 2 pts · Rang 5+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_stun`

## `stlboy:sk_orb` — Sens Gravitationnel

- cache, type `multiple`, source : origine
- description en jeu : Tu commences à sentir le poids des choses — et le peu qu'il leur faut pour rester où elles sont. ⚙ Ouvre la branche des orbes (Trou noir, Trou blanc et leurs augments). Aucun effet seul. Coût 1 pt · Rang 2+
- sous-powers : `mark=action_over_time`
- pose les tags : `stlboy_sk_orb`

## `stlboy:sk_orb_dense` — Cœur Dense

- visible, type `multiple`, source : arbre (cout 4, parent `stlboy:sk_absorb`)
- description en jeu : Tasse les ténèbres plus fort, et le centre mord plus fort. ⚙ Le cœur qui blesse de l'orbe est 40 % plus large. Épique · Neptune · ◆ Puits gravitationnel · Coût 4 pts · Rang 6+ · Exclut Horizon Large
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_dense`

## `stlboy:sk_orb_devour` — Horizon des Événements

- visible, type `multiple`, source : arbre (cout 3, parent `stlboy:sk_absorb`)
- description en jeu : Au-delà de l'horizon, plus rien ne proteste. ⚙ Attraction, poussée et recul des orbes ×1,6. Rare · Neptune · ◆ Puits gravitationnel · Coût 3 pts · Rang 4+ · Exclut Orbes Persistants
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_force`

## `stlboy:sk_orb_linger` — Orbes Persistants

- visible, type `multiple`, source : arbre (cout 3, parent `stlboy:sk_absorb`)
- description en jeu : Certaines tempêtes refusent de finir. ⚙ Les orbes vivent 20 s au lieu de 10 et se rechargent plus vite. Rare · Neptune · ◆ Puits gravitationnel · Coût 3 pts · Rang 4+ · Exclut Horizon des Événements
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_linger`

## `stlboy:sk_orb_wide` — Horizon Large

- visible, type `multiple`, source : arbre (cout 4, parent `stlboy:sk_absorb`)
- description en jeu : Ouvre les bras. L'attraction porte plus loin que tu ne l'as jamais voulu. ⚙ Rayon d'attraction / poussée +2,5 blocs. Épique · Neptune · ◆ Puits gravitationnel · Coût 4 pts · Rang 6+ · Exclut Cœur Dense
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_owide`

## `stlboy:sk_ray` — Lentille Stellaire

- visible, type `multiple`, source : arbre (cout 1, parent `stlboy:cls_nebula`)
- description en jeu : Tu apprends à plier la lumière jusqu'à ce qu'elle continue. ⚙ Le Souffle perce +1 cible (base : 1, +1 tous les 5 niveaux, +1 au Rang 9). Commun · Nébuleuse · Coût 1 pt · Rang 1+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_ray`

## `stlboy:sk_ray_bind` — Lumière Liante

- visible, type `multiple`, source : arbre (cout 4, parent `stlboy:sk_ray_pen2`)
- description en jeu : Les étoiles retiennent ce qu'elles marquent. ⚙ Chaque Constellation inflige Lenteur III pendant 3 s. Épique · Nébuleuse · ◆ Tisseuse · Coût 4 pts · Rang 6+ · Exclut Œil de Lynx
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_bind`

## `stlboy:sk_ray_deadeye` — Œil de Lynx

- visible, type `multiple`, source : arbre (cout 4, parent `stlboy:sk_ray_far`)
- description en jeu : La pitié est un choix que les étoiles n'ont jamais appris. ⚙ Seuil d'exécution +3 % PV max (base 5 % → 12 % selon le niveau). Pas sur les boss. Épique · Nébuleuse · ◆ Chasseresse · Coût 4 pts · Rang 6+ · Exclut Lumière Liante
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_dead`

## `stlboy:sk_ray_edge1` — Tranchant Stellaire

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_sun_style_photo`)
- description en jeu : La lumière apprend où trancher. ⚙ Chaque pulsation +0,1 dégât, chaque Constellation +1. Les deux ×1,5 en surf. Peu commun · Soleil · ◆ Photosphère · Coût 2 pts · Rang 3+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_edge1`

## `stlboy:sk_ray_edge2` — Tranchant Stellaire II

- visible, type `multiple`, source : arbre (cout 3, parent `stlboy:sk_ray_edge1`)
- description en jeu : Plus tranchant qu'une aube. ⚙ Pulsation +0,1, Constellation +1,5 (s'ajoute au Tranchant I). Rare · Soleil · ◆ Photosphère · Coût 3 pts · Rang 4+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_edge2`

## `stlboy:sk_ray_edge3` — Tranchant Stellaire III

- visible, type `multiple`, source : arbre (cout 4, parent `stlboy:sk_ray_edge2`)
- description en jeu : Même les ténèbres tressaillent. ⚙ Pulsation +0,2, Constellation +2,5. Avec les trois : pulsation 0,8, Constellation 9. Épique · Soleil · ◆ Photosphère · Coût 4 pts · Rang 6+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_edge3`

## `stlboy:sk_ray_far` — Vue Lointaine

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_neb_style_hunt`)
- description en jeu : L'horizon est une habitude dont tu te défais. ⚙ Portée du Souffle ×1,125. Peu commun · Nébuleuse · ◆ Chasseresse · Coût 2 pts · Rang 3+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_far`

## `stlboy:sk_ray_focus` — Faisceau Focalisé

- visible, type `multiple`, source : arbre (cout 3, parent `stlboy:sk_ray_far`)
- description en jeu : Un couteau de lumière plutôt qu'une lanterne. ⚙ Portée ×1,3, perforation plafonnée à 2 cibles, pulsations 15 % plus rapides. Rare · Nébuleuse · ◆ Chasseresse · Coût 3 pts · Rang 4+ · Exclut Faisceau Large
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_focus`

## `stlboy:sk_ray_pen2` — Lance Prismatique

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_neb_style_weave`)
- description en jeu : Un second ennemi n'est qu'une ligne plus longue. ⚙ Le Souffle perce +1 cible de plus. Sans effet avec Rayon Focalisé. Peu commun · Nébuleuse · ◆ Tisseuse · Coût 2 pts · Rang 3+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_pen2`

## `stlboy:sk_ray_rain` — Pluie d'étoiles

- visible, type `multiple`, source : arbre (cout 5, parent `stlboy:sk_ray_deadeye`)
- description en jeu : Ouvre la main, et le ciel s'y vide. ⚙ Éclats d'étoile : 5 charges, 1 par seconde, chaque éclat +0,6 dégât. Légendaire · Nébuleuse · ◆ Chasseresse · Coût 5 pts · Rang 8+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_rain`

## `stlboy:sk_ray_recoil` — Pas cométaire

- visible, type `multiple`, source : arbre (cout 1, parent `stlboy:cls_nebula`)
- description en jeu : La lumière coule à travers toi, pas contre toi. Tu continues d'avancer pendant qu'elle se déverse. ⚙ Hors surf, tirer ne t'immobilise plus : tu te déplaces librement pendant le tir. La charge t'immobilise toujours. Commun · Nébuleuse · Coût 1 pt · Rang 1+
- sous-powers : `mark=action_on_callback`

## `stlboy:sk_ray_thick` — Lentille Large

- visible, type `multiple`, source : arbre (cout 1, parent `stlboy:cls_sun`)
- description en jeu : Un fil de lumière devient un fleuve. ⚙ Hitbox du rayon d'une taille au-dessus : 1 → 1,6 → 2,2 blocs de large (taille max 3). Commun · Soleil · Coût 1 pt · Rang 1+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_thick`

## `stlboy:sk_ray_ward` — Rideau de lumière

- visible, type `multiple`, source : arbre (cout 3, parent `stlboy:sk_neb_style_weave`)
- description en jeu : Rien ne traverse une étoile qui tombe. ⚙ Les projectiles et les sorts (Iron's Spells, Hazen n Stuff, Ars Nouveau) qui traversent ton Souffle sont réduits en cendres. Les armes lancées (tridents…) tombent simplement, et les tirs des autres Surfers passent. Rare · Nébuleuse · ◆ Tisseuse · Coût 3 pts ·…
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_rward`

## `stlboy:sk_ray_wide` — Faisceau Large

- visible, type `multiple`, source : arbre (cout 3, parent `stlboy:sk_neb_style_weave`)
- description en jeu : Pourquoi viser, quand on peut les noyer de lumière ? ⚙ Rayon d'une taille plus épais, +2 cibles percées, portée ×0,75. Rare · Nébuleuse · ◆ Tisseuse · Coût 3 pts · Rang 4+ · Exclut Faisceau Focalisé
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_wide`

## `stlboy:sk_self` — Corps d'Astre

- visible, type `multiple`, source : arbre (cout 1, parent `stlboy:cls_betelgeuse`)
- description en jeu : Quelque chose de petit et de lumineux s'installe dans ta poitrine. ⚙ PV max +2 (+1 ♥). Commun · Bételgeuse · Coût 1 pt · Rang 1+
- sous-powers : `attrs=attribute`

## `stlboy:sk_self_guard` — Gardien

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_self`)
- description en jeu : Sois le mur sur lequel les ténèbres se brisent. ⚙ ◆ Style : la voie du protecteur (Égide stellaire, Masse critique, Étoile à neutrons). PV max +4 (+2 ♥), résistance au recul +10 %. Peu commun · Bételgeuse · Coût 2 pts · Rang 3+ · Exclut Chasseur
- sous-powers : `attrs=attribute`, `mark=action_on_callback`

## `stlboy:sk_self_hunter` — Chasseur

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_self`)
- description en jeu : Sois la lumière qui les trouve. ⚙ ◆ Style : la voie de la riposte (Foulée de météore, Épines stellaires, Dernier souffle). Vitesse +6 %. Chaque pulsation du Souffle +0,2 dégât. Peu commun · Bételgeuse · Coût 2 pts · Rang 3+ · Exclut Gardien
- sous-powers : `mark=action_on_callback`, `attrs=attribute`
- pose les tags : `stlboy_sk_hunter`

## `stlboy:sk_self_skin` — Peau Cosmique

- visible, type `multiple`, source : arbre (cout 1, parent `stlboy:cls_betelgeuse`)
- description en jeu : La lumière durcit quand il le faut. ⚙ Dégâts des projectiles subis -8 %. Commun · Bételgeuse · Coût 1 pt · Rang 1+
- sous-powers : `mark=action_on_callback`, `proj=modify_damage_taken`

## `stlboy:sk_self_stride` — Foulée de Météore

- visible, type `multiple`, source : arbre (cout 3, parent `stlboy:sk_self_hunter`)
- description en jeu : Tombe comme si tu l'avais voulu. ⚙ Vitesse +6 % de plus, dégâts de chute -30 %. Rare · Bételgeuse · ◆ Chasseur · Coût 3 pts · Rang 4+
- sous-powers : `attrs=attribute`, `mark=action_on_callback`

## `stlboy:sk_self_vit2` — Corps d'Astre II

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_self`)
- description en jeu : Plus brillant encore. ⚙ PV max +2 (+1 ♥). Peu commun · Bételgeuse · Coût 2 pts · Rang 3+
- sous-powers : `mark=action_on_callback`, `attrs=attribute`

## `stlboy:sk_self_ward` — Égide Stellaire

- visible, type `multiple`, source : arbre (cout 3, parent `stlboy:sk_self_guard`)
- description en jeu : Une armure de lumière froide et patiente. ⚙ Dégâts des projectiles -6 % de plus, dégâts magiques -13 % (Iron's Spells compris). Rare · Bételgeuse · ◆ Gardien · Coût 3 pts · Rang 4+
- sous-powers : `mark=action_on_callback`, `proj=modify_damage_taken`, `magic=modify_damage_taken`

## `stlboy:sk_sn` — Trou de ver

- cache, type `multiple`, source : origine
- description en jeu : Deux orbes, une collision impossible. Même les étoiles tressaillent. ⚙ Projette ton Trou blanc dans ton Trou noir → Trou de ver : champ de 10 blocs pendant 20 s. ⚙ Ennemis à l'intérieur : ralentis, aveuglés, ils perdent de vue ce qui est dehors et ne peuvent pas se téléporter. Recharge 40 s. ⚙ Rang …
- sous-powers : `mark=action_over_time`
- pose les tags : `stlboy_sk_sn`

## `stlboy:sk_speed1` — Vitesse de libération I

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_aur_style_comet`)
- description en jeu : Le ciel cesse de te retenir. ⚙ Vitesse max du surf +10 %. Peu commun · Aurore · ◆ Comète · Coût 2 pts · Rang 3+
- sous-powers : `mark=action_on_callback`

## `stlboy:sk_speed2` — Vitesse de libération II

- visible, type `multiple`, source : arbre (cout 3, parent `stlboy:sk_speed1`)
- description en jeu : L'horizon se courbe. ⚙ Vitesse max du surf +10 % de plus. Rare · Aurore · ◆ Comète · Coût 3 pts · Rang 4+
- sous-powers : `mark=action_on_callback`

## `stlboy:sk_speed3` — Vitesse de libération III

- visible, type `multiple`, source : arbre (cout 4, parent `stlboy:sk_speed2`)
- description en jeu : Tu laisses les nuages derrière toi comme de la poussière. ⚙ Vitesse max du surf +10 % de plus (≈ 15,6 blocs/s au total). Épique · Aurore · ◆ Comète · Coût 4 pts · Rang 6+
- sous-powers : `mark=action_on_callback`

## `stlboy:sk_sun_comb` — Combustion

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_sun_style_pyre`)
- description en jeu : Ce qui brûle déjà brûle plus vite. ⚙ Les pulsations du Souffle font +0,1 dégât aux cibles en feu ou en éruption solaire. Peu commun · Soleil · ◆ Brasier · Coût 2 pts · Rang 3+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_comb`

## `stlboy:sk_sun_corona2` — Couronne ardente

- visible, type `multiple`, source : arbre (cout 5, parent `stlboy:sk_sun_crown`)
- description en jeu : La couronne s'étend en incendie. ⚙ Ta Couronne solaire porte à 4,5 blocs et fait 2 dégâts par seconde au contact. Légendaire · Soleil · ◆ Brasier · Coût 5 pts · Rang 8+ · Exclut Éruption solaire
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_corona2`

## `stlboy:sk_sun_crown` — Couronne solaire

- visible, type `multiple`, source : arbre (cout 4, parent `stlboy:sk_sun_comb`)
- description en jeu : Une couronne de feu tourne autour de toi. ⚙ Les ennemis à 3 blocs brûlent et prennent 1 dégât cosmique par seconde. Épique · Soleil · ◆ Brasier · Coût 4 pts · Rang 6+
- sous-powers : `aura=action_over_time`
- appelle : `stlboy:cls/sun_crown`

## `stlboy:sk_sun_heat` — Chaleur

- visible, type `multiple`, source : arbre (cout 1, parent `stlboy:cls_sun`)
- description en jeu : La lumière des étoiles n'est pas douce. ⚙ Les pulsations du Souffle embrasent la cible d'une Éruption solaire pendant 3 s. Commun · Soleil · Coût 1 pt · Rang 1+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_heat`

## `stlboy:sk_sun_heat2` — Brasier

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_sun_style_pyre`)
- description en jeu : Le feu prend son temps. ⚙ Les pulsations du Souffle embrasent la cible d'une Éruption solaire 4 s au lieu de 3. Peu commun · Soleil · ◆ Brasier · Coût 2 pts · Rang 3+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_heat2`

## `stlboy:sk_sun_nova` — Supernova intime

- visible, type `multiple`, source : arbre (cout 6, parent `stlboy:sk_sun_crown`)
- description en jeu : Quand ta lumière va s'éteindre, elle explose. ⚙ Sous 30 % de vie : tu exploses (8 dégâts à 6 blocs) et gagnes Résistance II 3 s. Une fois par minute. Mythique · Soleil · ◆ Brasier · Coût 6 pts · Rang 9+
- sous-powers : `cd=resource`, `cool=action_over_time`, `trigger=action_over_time`
- appelle : `stlboy:cls/sun_nova`

## `stlboy:sk_sun_photo` — Photosphère

- visible, type `multiple`, source : arbre (cout 3, parent `stlboy:sk_sun_style_photo`)
- description en jeu : Ta surface brille plus fort. ⚙ Chaque pulsation du Souffle +0,1 dégât. Rare · Soleil · ◆ Photosphère · Coût 3 pts · Rang 4+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_photo`

## `stlboy:sk_sun_style_photo` — Photosphère

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_ray_thick`)
- description en jeu : La surface d'une étoile est ce qu'elle a de plus brillant. ⚙ ◆ Style : la voie du rayon. Portée du Souffle +15 %. Ouvre la lignée Tranchant et l'Éruption solaire. Peu commun · Soleil · Coût 2 pts · Rang 3+ · Exclut Brasier
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_rng1`, `stlboy_style_photo`

## `stlboy:sk_sun_style_pyre` — Brasier

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_sun_heat`)
- description en jeu : Tiens-toi dans le feu. Tu es ce qu'il rêve de devenir. ⚙ ◆ Style : la voie de la brûlure au contact. Dégâts de feu subis -60 %, tes Éruptions solaires brûlent +1 s. Ouvre la lignée Couronne. Peu commun · Soleil · Coût 2 pts · Rang 3+ · Exclut Photosphère
- sous-powers : `mark=action_on_callback`, `fireproof=modify_damage_taken`
- pose les tags : `stlboy_sk_pyre`, `stlboy_style_pyre`

## `stlboy:sk_sun_warm` — Lumière du foyer

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:cls_sun`)
- description en jeu : Un petit soleil reste un soleil pour ceux qui s'en approchent. ⚙ ✚ Équipe : les autres joueurs à 6 blocs reçoivent Résistance au feu. Peu commun · Soleil · Coût 2 pts · Rang 5+
- sous-powers : `aura=action_over_time`
- appelle : `stlboy:team/sun_warm`

## `stlboy:sk_tide` — Passage des Marées

- visible, type `multiple`, source : arbre (cout 2, parent `stlboy:sk_move`)
- description en jeu : L'eau n'est qu'un ciel plus lent. Tu apprends à la nager comme la lumière. ⚙ Nage dans l'eau +30 %. Tu respires toujours sous l'eau. Peu commun · Aurore · Coût 2 pts · Rang 3+
- sous-powers : `mark=action_on_callback`, `attrs=attribute`

## `stlboy:sk_ult_flare` — Éruption solaire

- visible, type `multiple`, source : arbre (cout 5, parent `stlboy:sk_ray_edge3`)
- description en jeu : Une constellation achevée ne s'éteint pas. Elle éclate. ⚙ Chaque Constellation achevée entre en éruption : 6 dégâts cosmiques aux ennemis à 4 blocs. Légendaire · Soleil · ◆ Photosphère · Coût 5 pts · Rang 8+ · Exclut Couronne ardente
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_uflare`

## `stlboy:sk_ult_harvest` — Moisson stellaire

- visible, type `multiple`, source : arbre (cout 5, parent `stlboy:sk_mag_reach`)
- description en jeu : Le monde vide ses poches pour toi. ⚙ Les objets à 12 et l'expérience à 20 blocs viennent à toi, Chance +1. Légendaire · Aurore · ◆ Halo · Coût 5 pts · Rang 8+ · Exclut Anneau d'aurore
- sous-powers : `mark=action_on_callback`, `pull=action_over_time`, `attrs=attribute`

## `stlboy:sk_ult_light` — Vitesse de la lumière

- visible, type `multiple`, source : arbre (cout 6, parent `stlboy:sk_speed3`)
- description en jeu : Rien dans ce ciel n'est plus rapide. Rien ne le sera jamais. ⚙ Vitesse max du surf +15 %. Mythique · Aurore · ◆ Comète · Coût 6 pts · Rang 9+
- sous-powers : `mark=action_on_callback`
- pose les tags : `stlboy_sk_ulight`

## `stlboy:sk_ult_neutron` — Étoile à neutrons

- visible, type `multiple`, source : arbre (cout 6, parent `stlboy:sk_self_ward`)
- description en jeu : Une cuillère de toi pèserait une montagne. ⚙ PV max +6 (+3 ♥), +30 % de résistance au recul, -5 % de vitesse. Mythique · Bételgeuse · ◆ Gardien · Coût 6 pts · Rang 9+
- sous-powers : `mark=action_on_callback`, `attrs=attribute`

## `stlboy:sk_well` — Puits de Gravité

- cache, type `multiple`, source : origine
- description en jeu : Refermer le poing sur le vide, et le vide se referme. Quelque chose d'affamé répond. ⚙ Maintiens Secondaire : invoque et dirige un Trou noir. Molette : le pousser / l'attirer. ⚙ Vit 10 s, recharge 20 s. Attire ennemis et butin vers son cœur ; force et rayon grandissent avec le Rang. Coût 2 pts · Ran…
- sous-powers : `mark=action_over_time`
- pose les tags : `stlboy_sk_well`

## `stlboy:sky_events` — Ciel vivant

- cache, type `multiple`, source : origine
- description en jeu : Vraies pluies d'étoiles filantes, marques d'échec durables, règles du serveur.
- sous-powers : `shower=action_over_time`, `shower_fx=action_over_time`, `scar_milk=milk_immunity`, `scar_clear=action_over_time`, `rules=action_over_time`
- appelle : `stlboy:pack/rule`, `stlboy:shower/fx`, `stlboy:shower/on`

## `stlboy:star_anchor` — Ancre d'étoile

- visible, type `multiple`, source : origine
- description en jeu : Tu ne peux pas dormir : la nuit est ta demeure. Reste immobile sous un ciel ouvert et trace ta propre constellation parmi les étoiles ; elles se souviendront de l'endroit où tu te tenais.
- sous-powers : `charge=resource`, `cd=resource`, `cool=action_over_time`, `ritual=action_over_time`, `hold=resource`, `key=action_on_key_press`, `hold_decay=action_over_time`
- appelle : `stlboy:anchor/cancel`, `stlboy:anchor/charge`

## `stlboy:stardust` — Poussière d'Étoile

- visible, type `multiple`, source : origine
- description en jeu : Chaque éclat d'étoile que tu recueilles rallume un peu de la lumière endormie en toi. Éclat après éclat, l'étincelle devient comète, puis étoile — jusqu'à l'embrasement d'une supernova.
- sous-powers : `gain=resource`, `rank=resource`, `tier_0=resource`, `tier_1=resource`, `tier_2=resource`, `tier_3=resource`, `tier_4=resource`, `tier_5=resource`, `tier_6=resource`, `tier_7=resource`, `tier_8=resource`, `tier_9=resource`, `lock_3=resource`, `lock_5=resource`, `lock_6=resource`, `lock_7=resource`, `lock_10=resource`, `fill=action_over_time`, `rank_up=action_over_time`, `total=resource`, `level=resource`, `level_calc=action_over_time`, `figura_mark=action_over_time`
- appelle : `stlboy:fig/mark`

## `stlboy:starfrag` — Stellar Fragility

- visible, type `multiple`, source : origine
- description en jeu : Your astral body is too light to bear the burdens of mortals. Metal chains you to the ground, and every plate of armor is an anchor dragging you from the sky.
- sous-powers : `weight=resource`, `weigh=action_over_time`, `slow_forward=action_on_key_press`, `slow_back=action_on_key_press`, `slow_left=action_on_key_press`, `slow_right=action_on_key_press`, `arcane_head=attribute`, `arcane_chest=attribute`, `arcane_legs=attribute`, `arcane_feet=attribute`

## `stlboy:starlight` — Faim Stellaire

- visible, type `multiple`, source : origine
- description en jeu : La nourriture des mortels n'est que cendre sur ta langue. Tu te nourris de lumière et d'énergie brute : la lumière des étoiles qui tombe sur toi, la vie que tu arraches à tes ennemis, les éclats du cosmos que tu écrases dans ta main.
- sous-powers : `no_food=prevent_item_use`, `no_vanilla_use=prevent_item_use`, `absorb=action_on_key_press`, `starlight_day=action_over_time`, `starlight_night=action_over_time`, `starlight_end=action_over_time`, `siphon_small=self_action_on_kill`, `siphon_big=self_action_on_kill`, `siphon_huge=self_action_on_kill`, `siphon_player=self_action_on_kill`, `edible_small=tooltip`, `edible_medium=tooltip`, `edible_large=tooltip`, `edible_huge=tooltip`, `hungry_notice=action_over_time`
- appelle : `stlboy:fx/depart`

## `stlboy:stellar_breath` — Souffle Stellaire

- visible, type `multiple`, source : origine
- description en jeu : Tu rassembles la lumière de mille soleils au creux de ta paume, et pendant une seconde le monde retient son souffle. Puis le ciel s'ouvre — et chaque étoile que tu traces sur ton ennemi devient une constellation.
- sous-powers : `charge=resource`, `firing=resource`, `pt=resource`, `need_release=resource`, `cd=resource`, `stars=resource`, `core=action_over_time`, `hum=action_over_time`, `interrupt=action_when_damage_taken`, `feedback=action_over_time`, `dx=resource`, `dy=resource`, `dz=resource`, `locked=resource`, `flight_lock=action_over_time`, `lock_clear=action_over_time`, `slow_aim=modify_cursor_speed`, `blen=resource`, `siphon=resource`, `siphon_feed=action_over_time`, `stars_sync=action_over_time`, `beam_mount=action_over_time`, `charge_r3=action_over_time`, `charge_r6=action_over_time`, `charge_r9=action_over_time`, `idle=resource`, `idle_count=action_over_time`, `root=action_over_time`, `fp_hide=prevent_entity_render`, `cd_tick=action_over_time`, `charge_fov=modify_fov`
- appelle : `stlboy:breath/beam_end`, `stlboy:breath/beam_spawn`, `stlboy:breath/cadence`, `stlboy:breath/charge_fx`, `stlboy:breath/draw`, `stlboy:breath/fire_wave`, `stlboy:breath/lock_new`, `stlboy:breath/miss`, `stlboy:breath/pulse`, `stlboy:breath/sync`

## `stlboy:toolkit` — Rituels d'Astre

- visible, type `multiple`, source : origine
- description en jeu : Les petites habitudes d'un corps fait de ciel : un journal qui se souvient de toi, des souvenirs qui attendent sur des autels oubliés, et des singularités qu'on renvoie d'un revers à travers le ciel.

## `stlboy:voice` — Voix stellaire

- cache, type `replace_sound_emission`, source : origine

