# Changelog

All notable changes to **Stellar Surfer** (datapack) and **Stellar Surfer — Cosmic Visuals** (resource pack).
Both packs share the same version number and must be used together.

Format: one section per version, newest first. `DP` = datapack, `RP` = resource pack.

---

## [1.2.11] — 2026-12-12

### Datapack
#### Comfort
- **Movement costs far less hunger, and it gets cheaper as you level up.** Surfing, flight boosts, dodges and Graviton thrusts now cost about a third of what they did at the start, and the cost drops by 4% with every Stardust level instead of rising (down to about a fifth of the old cost at the top). Measured: one minute of surfing burns 12 exhaustion at level 0 (was 36) and 7.2 at the top level (was 72). Stellar Breath pulses follow the same rule.
- **Stellar Breath charges in 1 s** (0.75 s at Rank 3, 0.6 s at Rank 6, 0.5 s at Rank 9). The charge sounds, the HUD gauge and the field of view follow the new timing.
- **Constellation stars stay 5 s on a target.** Stars no longer vanish the moment your beam leaves a foe: they stay 5 s after your last hit. Strafe through, fire, turn away, come back and keep stacking. Several Surfers still keep their own constellations apart.
- **Fast first pulse.** A beam unleashed while surfing fast now counts its very first pulse as a fast one and adds a clear bonus: +0.5 damage on that pulse. The penalties for standing still are unchanged.
- **Stardust from kills follows the foe's max health.** Each kill now gives 1 Stardust per 10 max health of the foe (at least 1), with no per-monster limit: a 20-health zombie gives 2, a 200-health one gives 20. The cap of about 20 per minute only applies to foes of 40 health or less (anti-farm); big kills always count. Class affinities, moons, meteor showers, space and modpack-difficulty bonuses still stack on top.
- **Mobs no longer track you from across the map: only at night under the open sky.** Your starlight used to give every monster within 48 blocks +32 blocks of detection, for good. Now it is +12, only at night under the open sky (or while you are Hunted), and it fades once you leave. Monsters marked by the old bonus are fixed when the world loads or when you come near them.

#### Stellar Path: a new skill screen
- **K and the Journal open the Stellar Path**, a new window instead of the old Apoli skill tree. The first page shows the five classes; each class has its own page where its skills form a constellation drawn in the shape of its element (the Sun's disc and rays, Neptune's ring, the Nebula's spiral galaxy, the Aurora's three ribbons, Betelgeuse's red giant). Click a star to learn it, with the same rules as before.
- **Abilities page.** The "Powers" line of the Journal is now a framed button that opens a page listing your actives and passives with their key.
- **Smoother Journal.** The Journal slides open with a soft fade, and its central star turns every tick.

### Resource pack
- Updated English and French texts for the new hunger costs, the 1 s charge, the 5 s stars, the fast first pulse, the night-only glow and Stardust from kills.
- **New art direction, "Astral Filigree":** a night-indigo to teal sky with a faint violet nebula and fine gold filigree frames, for the Journal card and bars, the Stellar Path, the origin description banner, ability medallions and class emblems. The HUD moves from violet to astral blue (gold still means full or ready), and the twinkle and wisp particles get softer star shapes.
- English and French texts for the Stellar Path and the Abilities page.

### Mod
- Contains datapack 1.2.11 and resource pack 1.2.11: movement is cheaper, Stellar Breath charges in 1 s, constellation stars stay 5 s, a fast first pulse, Stardust from kills scales with the foe's max health, mobs only track you from afar at night under the open sky, the new Stellar Path skill screen and the "Astral Filigree" art direction.
- The mod keeps its own constellation skill screen on Apoli's skill tree key; the Stellar Path is opened from the Journal.
- Built against Apoli 1.147.0 and Origins 1.55.0.

---

## [1.2.10] — 2026-12-11

### Datapack
#### Fixes
- **No more "Stunned" in mid-air.** The surf crash compared the speed you asked for with the distance the server saw you travel. When the server lagged ("Can't keep up", heavy modpacks, chunk loading), your position froze for a few ticks on its side and the surf thought you had hit a wall. Now a crash also needs a real block touching you on the side you are surfing toward (wall, tree, ceiling, ground when diving). Grazing a wall sideways or skimming the ground no longer counts either.

### Resource pack
- No changes since 1.2.9 (version number aligned with the datapack).

### Mod
- Contains datapack 1.2.10 and resource pack 1.2.10: the surf no longer stuns you in mid-air when the server lags.
- Built against Apoli 1.147.0 and Origins 1.55.0.

---

## [1.2.9] — 2026-12-11

### Datapack
#### Combat rewards movement
- **Stellar Breath now feeds on momentum.** Moving fast (1.5 blocks or more between two pulses) adds +0.1 damage per pulse. Nearly standing still halves the damage and removes the flight bonus. After 1 second without moving, the beam stops hurting (no damage, no constellation stars, no prism) until you move again. Hovering above a target and lasering it forever is over.

#### Origin screen
- The origin description is rewritten in a more mysterious tone, and the ROLE / POWERS / PATH / IMMUNITIES / WEAKNESS summary box is gone. The badges below still give the clear facts.

#### Fixes
- Losing the Stellar Surfer origin cleans everything up again: the cleanup function failed to load since 1.2.8, so an ex-Surfer kept some tags and compatibility powers.

### Resource pack
- New, softer **flight and hover sound** (a stellar wind) instead of the resonance + conduit mix, played a little less often to avoid the phasing effect.
- Texts (EN/FR): the new origin description, and the message shown when a still beam fades.

### Mod
- Contains datapack 1.2.9 and resource pack 1.2.9: Stellar Breath rewards movement, softer flight sound, new origin description, origin cleanup fix.
- Built against Apoli 1.147.0 and Origins 1.55.0.


---

## [1.2.8] — 2026-12-10 — "Living Sky"

### Datapack
#### Controls
- **No more shooting with the mouse.** Stellar Breath (the laser) is on the **Primary power key (G)**, Star Shards on **X** (tap = one shard, hold = burst). Left and right clicks open chests and doors normally again. Striking an orb with a left click still sends it flying.
- The unused "Stellar Breath" key (R) was removed from the Controls screen.
- Laser: heavier charge-up (pulses, narrowing field of view, shockwave on release) and a new celestial sound instead of the Warden's sonic boom. The impact point no longer hides the target.

#### Aster's Journal and the Stellar Path
- The **Journal** opens in its own window (J): an identity card with your portrait, class, rank, power and trial stars and your next step.
- The **next step** follows what actually blocks you: unspent **Skill Points** (or swearing your class), an **Offering** you can make right now, the open trial, the Gravity Well / White Hole you still need, then the **Wither**, the **Ender Dragon** or your **first Wormhole**. Hover the **Offering needed** line to see its recipe; **Details** prints the same step in the chat.
- First time as a Surfer: a short welcome with the Journal and Skill Tree keys. **+1 Skill Point** reminds you of the Skill Tree key.
- **Trials in any order** from Rank 1, picked with the Journal arrows (The Hunger and The Mirror still need the Gravity Well / White Hole). Shrines ask before the trial starts ("Face it" / "Later").
- After each trial, choose **Aster's Reward**: the Gift or more Stardust (a Journal button brings the choice back if you close it).
- **Stars of the Firmament**: past Rank 10 and 25,000 Stardust, every 2,500 more lights a star (12 at most, +1.5% cosmic damage each).
- **"Realign the stars"** in the Journal: reset your skill tree for 1/4 of a bar (20 min cooldown).
- **Rank 3 styles**: two exclusive styles per class. Three Betelgeuse "+1 heart" nodes were removed.

#### Living Sky and Comet Impact
- Real **meteor showers** at night (+1 Stardust per kill while one lasts, banner in the Journal). Trial failure scars can no longer be cleansed with milk.
- **Comet Impact**: up to +32% cosmic damage on close hits at high speed. Crashing while surfing pins you for 1 s then stuns you for 1.5 s: you never bounce off a wall.
- New gamerules: `stlboy:sky_tier`, `stlboy:meteor_showers`, `stlboy:altar_dialogs`, `stlboy:cosmic_pvp`.

#### Multiplayer
- **`stlboy:cosmic_pvp`** (default `false`): cosmic powers no longer hit other players.
- Shrines: a shrine cleared by someone else no longer locks new Surfers out, a cleared trial can't be replayed, and the trial starts for the player who clicks.
- The **magnet** no longer steals other players' loot. The **+10 Execution Dust** bonus only counts when the target is a player who actually dies. **1 point per trial** (a duplicate award was removed).
- **Team nodes**: Hearth Light (Sun), Guiding Stars (Nebula), Ferryman (Neptune), Giant's Shadow (Betelgeuse), Halo (Aurora).

#### Relics
- **Focus** tooltips now read as stat lines (blue = bonus, red = cost, gold = class). Each Focus now has a drawback, and works from **Rank 2**.
- **Orbit Ring**: new recipe (amethyst shard, gold ingots, lapis block) and +25 max mana instead of +50.

#### Compatibility (only active when the mod is loaded)
- **Apotheosis**: Foci count as shields, so they take sockets, gems and affixes that apply while the Focus is held. Side effect: every echo shard is treated the same way.
- **Frostiful / Scorchful** (Thermoo): partial cold and heat resistance, stronger with the Horizon / Meteor Memories and the Nebula / Sun classes.
- **Enhanced Celestials 2**, **Ad Astra**, **Stellaris** and **Astral Sorcery**.

#### Fixes
- Effects applied several times by a duplicated script: meteor shower Stardust bonus (+1 instead of +3), comet crash stun and sound, the trial scar tag, the `stlboy:sky_tier` override and the scoreboard setup.

### Resource pack
- **Journal window** textures (card, panel, dialogue box, progress bar).
- Redrawn **solar flame** (round teardrop) and solar particle.
- Texts (EN/FR) for the new controls, the Journal guide and next steps, Offering recipes, shrine dialogues, Aster's Reward, the Stars of the Firmament, meteor showers, Comet Impact, the Rank 3 styles, team nodes, "Realign the stars", the new gamerules, the Focus stat tooltips and the mod compatibility messages.

### Mod
- Contains datapack 1.2.8 and resource pack 1.2.8: laser on G and shards on X (no more mouse shooting), Journal window and guide, trials in any order, Aster's Reward, Stars of the Firmament, meteor showers, Comet Impact, multiplayer fixes (`stlboy:cosmic_pvp`, shrines, magnet), Rank 3 styles, team nodes, and compatibility with Apotheosis, Frostiful / Scorchful, Enhanced Celestials 2, Ad Astra, Stellaris and Astral Sorcery.
- Built against Apoli 1.147.0 and Origins 1.55.0.

---

## [1.2.7] — 2026-12-04 — "Star Relics"

### Datapack
- **Five class Foci**, held in the **off hand** (craftable, see below). Each one carries magic schools, a class mechanic and a Stellar effect that works without any magic mod:
  - **Nebula Prism** (amethyst, ender pearl, crying obsidian): Eldritch / Ender / cast time, Hazen shadow. Nebula: mana regen +30% while airborne. Everyone: quieter sneaking, safer falls.
  - **Sun Heart** (gold, blaze powder, sunflower): Fire / Holy, Hazen radiance. Sun: mana regen +40% in daytime. Everyone: cosmic damage +10% by day.
  - **Neptune Lens** (prismarine shards and crystals, glass): Ender / Ice, Hazen cosmic. Neptune: cooldown reduction +12%. Everyone: +1 reach.
  - **Aurora Veil** (phantom membrane, feathers, glow ink sac): Lightning / Nature / Holy. Aurora: mana regen +60% while surfing. Everyone: heals half a heart every 10 s while surfing.
  - **Betelgeuse Ember** (redstone, magma cream, fire charge): Blood / Evocation. Betelgeuse: spell power +15% under half health. Everyone: cosmic damage +10% under half health.
- School bonuses: +7.5% for any Stellar Surfer, +15% when the Focus matches your class. Iron's Spellbooks and Hazen bonuses only apply if the mod is installed.
- **Orbit Ring** (Curios + Iron's Spellbooks only; lapis and gold nuggets): ring slot, +50 max mana, +10% mana regen.
- Arcane armour rule from 1.2.5 unchanged.

### Resource pack
- New item models and 16x16 textures: the five Foci and the Orbit Ring (echo shard model overrides 7410-7414 and 7420).
- New texts: item names, lore and descriptions (EN/FR).

### Mod
- Contains datapack 1.2.7 and resource pack 1.2.7. No code change.

---

## [1.2.6] — 2026-12-04 — "Hard Lessons"

### Datapack
- **Hold to fire**: hold **left click** (empty hand, not aiming at a block) to gather starlight, then Star Shards fire one after another while you hold. Hold **right click** (empty hands, not aiming at a block) to charge and fire the Stellar Breath. The keyboard keys still work; clicks on blocks keep their vanilla use.
- **Surf crashes hurt**: hitting a wall, a tree or a ceiling while surfing, or slamming into the ground at speed, deals damage scaled to your speed (about 3.5 hearts at cruising speed) and kills your momentum. Slow landings are safe.
- **Immunities are earned**: fire and lava (Meteor Trial), freezing (Horizon Trial), poison (Hunger Trial), wither (defeating the Wither). Water breathing stays from the start.
- **Orbs as skillshots**: a struck Black Hole, White Hole or Wormhole flies like a missile (1.6 blocks/tick, no slowdown) until it hits a block and stays there. You can only recall or steer it from within 24 blocks; orbs now survive up to 96 blocks away from you.
- **Smarter Star Shards**: a shard chasing a target goes over or around a wall instead of breaking on it, within its normal lifetime.
- **Sounds**: every Stellar sound is quieter, no sound is replayed higher than its natural pitch, vanilla sounds used by the origin are softer. New deep build-up while charging the Stellar Breath, new impact when a Wormhole is born.

### Resource pack
- All 36 cosmic sounds rebuilt: low-passed (no more shrill highs), lower pitches, same loudness for all and much quieter overall.
- New sounds: `cosmic.buildup` (laser charge: low drone, slowed choir swell, reversed air rush) and `cosmic.wh_impact` (Wormhole birth: air sucked in, then a sub boom and an air blast).
- New texts: surf crash message, earned immunities (EN/FR).

### Mod
- Contains datapack 1.2.6 and resource pack 1.2.6.
- First person: as a Stellar Surfer, held items levitate above your open hand (main hand and off hand). Items in use, maps and crossbows keep the vanilla view.

---

## [1.2.5] — 2026-12-03 — "Celestial Sounds"

### New
- **RP** **SFX update**: a new celestial sound set built from choirs, holy auras, chimes, star showers and sparkles (cut, re-pitched, reversed, layered). 34 sounds, mono so they stay positional, with variants for the most frequent ones. The Wormhole uses the same sounds, deeper and with an echo. Credits in `assets/stlboy/sounds/CREDITS.txt`.
- **DP** Generic vanilla calls now use these sounds: stardust gain (`cosmic.sparkle`), skill and ritual rings (`cosmic.ring`), Trial success (`cosmic.triumph`), teleports (`cosmic.whoosh`), beacon on/off/select and cosmic explosions (`cosmic.nova`).
- **DP + RP** **Arcane robes** (Iron's Spells, Hazen n Stuff, Ars Nouveau, Ars Elemental; tag `stlboy:arcane_armor`): each piece worn removes 1 Weight from Stellar Fragility, but the Surfer keeps only half of its armor (−12.5 % armor per piece). Spell stats stay whole.

### Fixed
- **DP** Surfing in first person: holding Sneak to dive no longer drops you into the crouching pose, so the camera stops dipping (forced standing pose while surfing in the air).

---

## [1.2.4] — 2026-11-26

### Fixed
- **DP** The origin's `max_players` (added in 1.2.3) was 1: on Origins 1.53+ only one player could pick Stellar Surfer. It is now **5**, matching the five Surfer slots of the multiplayer system (one per class).

---

## [1.2.3] — 2026-11-26

### Fixed
- **DP** **Compatibility with other origin packs**: the `origins:origin` layer file set `swappable: false`, `max_players_per_origin: 1`, `auto_choose`, `order`, `enabled` and `hidden`. Origins merges every pack's file for this shared layer, so these fields applied to the whole layer: every origin (Origins' own and other packs') became non-swappable and limited to one player. The file now only adds Stellar Surfer to the layer (`"replace": false`).
- **DP** The one-player limit now applies to Stellar Surfer only, through the origin's own `max_players: 1` (Origins 1.53+; older versions ignore it). Stellar Surfer is no longer forced non-swappable: the layer follows Origins' defaults and the other packs.

---

## [1.2.2] — 2026-11-26

### Fixed
- **DP** The Origins 1.53 window theme did not show: Origins prefixes a theme path that does not start with `textures/` with `textures/gui/choose_origin/`, so `stlboy:gui/origin` was looked up in the wrong folder. `custom_gui` now points to `stlboy:textures/gui/origin`.

### New
- **DP + RP** **Orb Strike**: attack (left click) your Black Hole or White Hole within 4 blocks and it flies off in the direction of the strike (1 block/tick, about 10 blocks), released even if you were steering it, and stops against blocks.

### Changed
- **DP + RP** **Cosmic Body merged into Astral Body**: one power entry for the body of light (fire, lava, freezing and poison immunity, water breathing, and the Rank bonuses).
- **DP + RP** **Starborn Rituals** refocused: Aster's Journal, the Trials (shrines in Fallen Altars, 3 attempts, death or fleeing fails) and Orb Strike. The Air Anchor (V) and Stellar Magnetism (Tab) hints are gone, they were duplicates of the skills' own entries.

---

## [1.2.1] — 2026-11-26

### Origins window theme
- **DP + RP** The Stellar Surfer origin sets **custom_gui** (Origins 1.53+): its choose and view screens use the Stellar Surfer theme (starry background, cosmic border, name plate, scroll bar and star impact dots from `stlboy:textures/gui/origin/`), only while this origin is shown. The datapack + resource pack version now gets the same window as the mod.
- **DP + RP** The impact tooltip reads **Magnitude** (`impact_name`, EN/FR).
- **DP** Origins 1.52 and older ignore the field: the window keeps its default look there.
- **Mod** The Java skin of the window steps aside on Origins 1.53+ (the theme comes from the datapack) and still applies on 1.52. Built against Origins 1.53 and Apoli 1.139.

---

## [1.2.0] — 2026-11-25

### Trials, rebuilt
- **DP** A trial **fails if you die** or leave the arena (72 blocks): it can no longer be completed from far away (dying while echoes were unloaded used to validate the Echo Siege).
- **DP** Trial creatures (echoes, meteors, motes...) disappear as soon as their trial ends, even if they were in unloaded chunks (no more leftover vexes).
- **DP** **3 attempts per shrine**; after the third failure the shrine crumbles and the memory waits for another shrine. A completed trial is consumed (its shrine falls into ruin).
- **DP + RP** Each trial has **its own consequence** on failure (Slowness, Weakness, Hunted, Darkness, Mining Fatigue, Hunger...). The "Press [B] to try again" message is gone.
- **DP** Shrines only appear in **Fallen Altars**, world structures (more frequent), never randomly next to the player.
- **DP** The Hunger: the motes are now star motes (not edible, no value), counted from your inventory and removed when the trial ends: no more amethyst duplication.

### The Surfer
- **DP + RP** New base power **Cosmic Body**: immune to **fire, lava, freezing and poison**, and **breathes underwater** (proper water breathing; the old trick could break the Figura marker).
- **DP + RP** Sun passive *Solar Heart* is now **Solar Flares burn 1 s longer** (fire immunity is now for every Surfer).
- **DP + RP** **Hunted** no longer triggers on every hit: **100 % chance at Rank 0, -8.5 % per Rank, never below 15 %**.
- **DP + RP** **Stellar Breath charges faster** at every Rank: 2.25 s → 1.65 s (Rank 3) → 1.3 s (Rank 6) → 0.9 s (Rank 9).
- **DP + RP** **Free float gets faster with Rank**: +25 % (Rank 3), +45 % (Rank 6), +60 % (Rank 9), not while Hunted.
- **DP + RP** New legendary Neptune skill **Infinite Distance** (Rank 8, 5 pts): when an enemy projectile or a monster gets close, space folds for 4 s: projectiles stop in mid-air, monsters crawl, -40 % damage taken (35 s recharge, costs a little hunger). The Stellar Path layout makes room for it.

### Modpack compatibility
- **DP** **Harder modpacks, stronger Surfer**: L2 Hostility, Enhanced AI, Cataclysm, Apotheosis, Born in Chaos, Goety, Iron's Spells, Hazen n Stuff, Mowzie's Mobs, Brutal Bosses... are detected (NeoForge conditions) and raise a difficulty tier: per tier +20 % Stardust, +10 % cosmic damage, +2 max health.
- **DP** **Enhanced AI**: cosmic damage (Star Shards, Breath, orbs) no longer counts as a bare-hand hit, so zombies stop "biting back" from 20 blocks away.

### Origin page
- **RP** New animated title banner **THE SHOOTING STAR** (twinkling stars, shooting star), then the fact sheet with a new *Immune* line.

### Figura avatar
- Curios accessories, Essential cosmetics and armour layers follow the animated pose; Iron's Spells cast pose; charge timing matches the faster Breath; no more debug messages in chat.

---

## [1.1.11] — 2026-11-21

### Origins window
- **RP** The resource pack no longer reskins the Origins window: the 1.1.9 global reskin replaced the window of every origin and of other packs. Only the NeoForge version keeps its Stellar Surfer skin, on the Stellar Surfer page only.
- **DP + RP** A real banner again at the top of the origin description, in the style of the CurseForge banner (starry nebula, pixel-art STELLAR SURFER title), followed by a short fact sheet: role, powers, path, weakness. The banner is cut into line strips, so it scrolls cleanly.

---

## [1.1.10] — 2026-11-21

### Aurora
- **DP** Ghost Step (and any invisibility) now hides every class particle: aura and surf trail no longer give the Surfer away.
- **DP** Richer Aurora aura: the veils slowly shift colour (green → teal → violet), ripple upward, sparkles fall from their tops and a soft halo pulses at your feet.

### Figura support
- **DP** The surf signal for the avatar refreshes twice as fast, so the avatar plays exactly one take-off and one landing animation.

### Figura avatar
- Cosmic skin fixed (Figura gives no access to the player's skin pixels): your skin with your class galaxy glowing over it, tinted second layer; no more error in chat.
- One surf-in / surf-out per take-off and landing; braking only on a real slowdown (no more brake while boosting).
- New: 6 stylish surf tricks (flat 360, front flip, grab, superman, cork, scissor kick) with a spinning star, every 7 to 13 s of steady surf.
- No sparks while invisible (Ghost Step).

---

## [1.1.9] — 2026-11-21

### Gameplay
- **DP** Elytra can no longer be used (a Surfer already flies). A short message explains why.
- **DP + RP** **Solar Flare** now lasts **3 s** by default (4 s with the advanced skill), shortened by Fire Protection (-15 % per level, up to -80 %) and by fire magic resistance (Iron's Spells). It looks like vanilla fire: a sheet of animated solar flames covering the whole target and facing the camera, instead of flames at the feet.

### Visuals
- **DP** Constellation: no more lines between the stars; the four stars now orbit around the target.
- **DP** Far fewer sparkles in the Stellar Breath beam (the helix is about 10 times lighter and starts 3 blocks ahead), for a clear view.

### Origins window (resource pack)
- **RP** Stellar Surfer skin for the Origins window in the resource pack version too (only the 10 textures of the *default* Origins theme are replaced; any pack placed above it keeps priority). The NeoForge version keeps skinning only the Stellar Surfer page.
- **DP + RP** The banner at the top of the origin description is replaced by a concrete summary: surfing, abilities, classes and weaknesses.

### Removed
- The *Stellar Surfer Visuals* add-on (1.1.8) is discontinued.

### Figura avatar
- The player's cape follows the animated model; crouching in the air no longer squashes the body; no extra animation when the surf starts or ends; idle poses only after 1 minute AFK; brighter cosmic skin; with shaders the model no longer turns into a translucent veil.

---

## [1.1.8] — 2026-11-21

### Cosmic Strength
- **DP + RP** Dragon's Breath no longer gives vanilla Strength (useless to a Surfer): it gives **Cosmic Strength**, a new effect. Cosmic damage +30 %, and the effects of cosmic abilities (shard slowness, orb stun, Constellation bind) are one level stronger and last 50 % longer.

### Stellar Path
- **DP** The holographic star map (key K) is removed.
- **New: Stellar Surfer Visuals**, a small client add-on for the datapack version: the exact constellation skill tree of the NeoForge version, the Stellar Surfer skin of the Origins window and the glowing orbs, with the datapack + resource pack. Do not install it with the all-in-one mod.

### Modrinth
- Descriptions link to the CurseForge pages of the datapack, resource pack and mod.

### Figura avatar
- Shader compatibility (Iris / Oculus): glowing parts switch to a shader-friendly render while a shader pack is on. Every avatar change is now published as its own release in the private repo.

---

## [1.1.7] — 2026-11-21

### Stellar Path in the datapack version
- **DP + RP** New holographic Stellar Path (key **K**): the same five-pointed constellation as the mod's screen appears in front of you, coloured by class. Left-click a star for its details, right-click to unlock it (same rules and points as Apoli). Closes with K, after 2 minutes or when you walk away.

### Constellation
- **DP** The Constellation now forms as a crown above the target's head instead of a square at mid-height: it no longer sinks into the ground on slopes, and every line stays attached to its stars.

### Class particles
- **DP + RP** New option in `/trigger stlboy.hud`: *My class particles*. Hides your own aura and trail for you only (better first-person view); other players still see them.
- **DP** Smaller Nebula clouds.

### Shrines
- **DP** Each trial shrine has its own architecture: circular colonnade (Ring Run), scorched crater (Meteors), five-pointed star with obelisks (Constellation), basin with floating islets (Star Motes), open amethyst geode (Echo), symmetric glass gallery (Mirror), standing obsidian ring (Horizon).
- **DP** In creative mode a shrine starts its trial right away (no rank, skill or open-sky requirement) for testing.

### Descriptions
- **RP** Pictures in the origin and Celestial Sigil descriptions are cut into line-high strips: they scroll and clip like text instead of spilling out of the window.

### NeoForge version
- **Mod** The skill screen fades in smoothly. Smaller, dimmer glow on orb cores so the Wormhole's spinning rings stay visible.

### Figura avatar
- One single surf-in / surf-out animation per take-off and landing; braking tilts the board backward; the cosmic skin now follows the exact shape of the skin (both layers); orb cast pose only when an orb is really out (not on cooldown).

---

## [1.1.6] — 2026-11-21

### Orbs
- **DP** Black Hole and White Hole no longer move passive creatures (farm animals, villagers, golems, pets, fish, armor stands...): they are neither pulled, pushed nor hit by the White Hole's touch. New tag `stlboy:passive_mobs`.

### Neptune: master of space, not water
- **DP + RP** New passive *Folded Space*: you reach blocks and creatures 1.5 blocks farther (replaces the underwater swimming/mining passive).
- **DP + RP** Water bubbles and drops are gone: the Neptune aura, trail and shards now use folding space ripples that orbit you and collapse inward. Tidal Shard renamed Gravity Shard.

### Nebula
- **DP + RP** New aura, trail and shard look: spiral gas clouds that grow and shift colour (violet, pink, cyan) around you, with star dust.

### Texts
- **RP** Skill descriptions: "Exclusive with" is now "Exclude" (FR: "Exclut").

### NeoForge version
- **Mod** The Cosmic Visuals resources are now a built-in pack, always active and on top of the pack list: orb and item models can no longer be hidden by other packs or mods (orbs showed as giant vanilla items).

### Figura avatar
- The second skin layer (hat, jacket, sleeves, pants) is kept. The avatar is downloadable as a zip from the private repo's "latest" release.

---

## [1.1.5] — 2026-11-20

### Skill tree
- **DP** Stellar Path is now a symmetric five-pointed star: one branch per class (Nebula on top, then Sun, Neptune, Aurora, Betelgeuse), each opening in a balanced fan with no crossing links. Positions are written in the skills (`placement`), so the datapack and the mod show the same shape.
- **DP + RP** Starry background for the tree in the Apoli screen.
- **Mod** New constellation skill screen replacing the Apoli one: a turning five-pointed star at the heart, one colour and one star model per class (spiral nebula, sun, ringed planet, aurora crystal, red giant), rays toward the classes, orbiting motes, light flowing in open branches, opening and unlock animations, pan and zoom.

### Visuals
- **RP** Round orb particles (wisp) redone in end-rod style: crisp opaque core, short halo, animated twinkle.
- **Mod** Glow halos on orbs, motes and constellation stars (bloom without shaders). Fixed: the halos no longer show as coloured squares in the Stellar Breath beam.
- **Mod** Stellar Surfer skin for the Origins window, only while Stellar Surfer is displayed; every other origin keeps your Origins theme (no Origins texture is replaced).

### Figura avatar
- Star Shard throws redone: bigger motions added on top of the current pose, release right when the shard leaves, flash and spark burst from the throwing hand; a two-hand double throw replaces the kick.

---

## [1.1.4] — 2026-11-19

### Particles visible without shaders
- **DP** Every custom particle (about 700 effects: orbs, Breath, auras, classes, trials...) now uses the *translucent* blend instead of *additive*. Additive light vanished on bright backgrounds unless a shader boosted the glow; translucent particles keep their colors in plain vanilla.
- **RP** Wisp, twinkle and aurora veil textures are more opaque so they stay readable with the new blend.
- **Figura** Charge spirals and other avatar particles use the same blend.

### NeoForge jar
- The all-in-one NeoForge jar (datapack + resource pack) is now also published on CurseForge and Modrinth as a mod.

---

## [1.1.3] — 2026-11-19

### Aurora class aura
- **DP + RP** New Aurora aura: the wavy ribbons circling the player are gone. Soft northern-light veils now ripple in an arc behind you (green, teal and violet, with shimmering rays), plus a few rising sparks. Visible without shaders (translucent blend).

---

## [1.1.2] — 2026-11-19

### White Hole
- **DP** The White Hole deflects projectiles again: arrows, tridents, fireballs, potions and spells (Iron's Spells, Ars Nouveau, Hazen n Stuff...) that enter its field are sent back toward their shooter, held or released. Range grows with the orb's power (4 / 5.2 / 6.4 blocks).
- **DP** The Deflection skill now sends them back 30% faster and makes them count as yours (same as before, but no longer the only way to deflect).

### Betelgeuse
- **DP + RP** New class perk, *Giant's Pride*: Hunted weakens as you rank up. It ends 10% faster per Rank (−50% at Rank 10); Rank 4: no more drag down after a hit; Rank 7: projectiles are no longer pulled toward you; Rank 10: no more slowdown.

---

## [1.1.1] — 2026-11-19

### Stellar Breath
- **DP** Calmer charge: the scattered particles are gone, only a soft light core remains in the hand (the Stellar Surfer Figura avatar draws ordered spirals converging into one or both hands, depending on the charge pose).

### Figura avatar support
- **DP** The hidden marker effect now also signals each real Star Shard cast, so the avatar plays a throw animation only when a shard actually leaves.

---

## [1.1.0] — 2026-11-19 · *First Light Reborn* — first full release

This release gathers every beta since 1.0.3. Highlights:

### Classes & survival
- Five classes (Nebula, Sun, Neptune, Aurora, Betelgeuse), each with a **permanent passive**, its **own aura** and **Star Shards** that change nature.
- **Solar Flare** (Sun): burns like fire for **2 damage per second**, ignores invulnerability frames, covers the whole target; flames now clearly visible without shaders.
- Smaller body, Starlight Veil against projectiles, dodge parry, no friendly fire on villagers / golems / pets, starglow instead of Darkness underground.

### Cosmic powers
- Wormhole: Rank 10 trip home with your allies; **Event Horizon** and **Light Curtain** destroy projectiles and spells (Iron's Spells, Hazen n Stuff, Ars Nouveau, Ars Elemental); thrown weapons just drop.
- Constellations lie flat around the target, scaled to its size, links drawn cleanly from star to star, flash finale.
- Smooth orbs that spin again, gentle Stellar Magnetism with Rank priority between Surfers.

### Trials
- **Meteor Rain** rebuilt: a closed arena (you cannot leave the ring), real 3D meteors falling from the sky with fire trails, red warning rings and an escalating rain.

### Compatibility
- Temperature and thirst immunity (Legendary Survival Overhaul, Tough As Nails, Cold Sweat), Enhanced AI bites, NeoForge mod jar.

---

## [1.0.14] — 2026-11-19 · *Familiar Sounds*

### Sounds
- **DP/RP** Back to the Minecraft sounds everywhere, except the **Wormhole**, which keeps its own space sounds (events `cosmic.wh_*`).

### Compatibility
- **DP** Ars Nouveau and Ars Elemental spell projectiles: ids checked against their source code and corrected (spell, arcing, homing and following projectiles, spell arrows, ice shards, phalanx, water jet, spikes).

---

## [1.0.13] — 2026-11-19 · *Sound of Space*

### Classes
- **DP/RP** Every class now has a **permanent passive**, shown in the skill tree: Nebula *Nebular Veil* (-15% damage taken in the air), Sun *Solar Heart* (immune to fire and lava), Neptune *Inner Tide* (swim and mine underwater freely), Aurora *Boreal Dawn* (1 health every 5 s), Betelgeuse *Giant's Mass* (+4 max health, +50% knockback resistance).
- **DP** Solar Flare flames now cover the whole target, scaling with its hitbox like vanilla fire.

### Visuals & sounds
- **RP** **18 original space sound effects**, fully synthesized for Stellar Surfer (no third-party samples), including a star chime and a constellation finale.
- **DP** Nearly 200 vanilla sounds of the origin replaced by these space sounds.
- **DP** Constellations are bigger around their target (frame and stars).
- **DP** Orb pieces spin on themselves again.

### Licensing
- **RP** Removed 24 files that were exact copies of Minecraft and Origins textures (HUD, Origins screen). Nothing changes visually; the pack now only ships original assets.

---

## [1.0.12] — 2026-11-19 · *Spellbreaker*

### Compatibility
- **DP** Event Horizon (Wormhole), Light Curtain (Breath) and the dodge parry now also destroy **spell projectiles** from Iron's Spells 'n Spellbooks, Hazen n Stuff, Ars Nouveau and Ars Elemental.
- **DP** Thrown weapons (tridents, enchanted weapons and the new `#stlboy:thrown_weapons` tag) are never destroyed: they stop and drop as if they had hit.

---

## [1.0.11] — 2026-11-19 · *Living Flame*

### Visuals
- **RP** Solar Flare flames redrawn with a full life cycle: a spark that grows into a white-hot flame, tears into rising tongues and fades into embers.
- **DP** Solar flame particles last exactly one cycle (Solar Flare and Sun aura).

---

## [1.0.10] — 2026-11-18 · *Galaxy Boards*

### Visuals
- **RP** The class surf boards now share the style of the cosmic skins: a star filled with the class galaxy (slowly drifting), a glowing rim and twinkling stars. Used by the Stellar Surfer Figura avatar.

---

## [1.0.9] — 2026-11-18 · *Star Boards*

### Visuals
- **RP** Five animated **surf boards**, one per class (custom model data 7150–7154 on leather horse armor): Nebula star swirling in dust, Sun star with blazing rays, Neptune star sending out ripples, Aurora star spinning with a ribbon, Betelgeuse five-pointed red giant that pulses. Used by the Stellar Surfer Figura avatar.

---

## [1.0.8] — 2026-11-18 · *Five Skies*

### Classes
- **DP/RP** Each class now has its **own aura** with its own 16×16 pixel-art particles: Nebula dust clouds circling with twinkling stars, Sun embers and solar flames, Neptune bubbles and falling drops, Aurora waving veil ribbons, Betelgeuse falling cinders with a red shockwave pulse.
- **DP/RP** The surf trail and the Star Shard impacts use the particles of your class.
- **RP** Solar Flare flames redrawn as crisp 16×16 pixel art.

---

## [1.0.7] — 2026-11-18 · *Solar Flare*

### Classes
- **DP** Star Shards change nature with your class: **Nebula** slows and reveals, **Sun** ignites, **Neptune** weighs down, **Aurora** heals you, **Betelgeuse** bursts in a small cosmic blast.
- **DP/RP** Sun fire is now a **Solar Flare**: burns like fire (1 damage per second, water and Fire Resistance put it out) but ignores invulnerability frames, with its own solar flames.
- **DP** *Cometary Recoil* becomes **Comet Stride**: out of surf, firing no longer roots you and you move freely (no more backward push).

### Orbs & constellations
- **DP** Black Hole and White Hole visuals now follow the orb in the same tick: smooth movement when you steer them.
- **DP** A **flash finale** when a constellation completes.
- **DP/RP** Thinner links; stars and links translucent again for a softer look without shaders.

### Survival & compatibility
- **DP** Thorns-like damage no longer triggers Hunted (it no longer drags you down).
- **DP** Enhanced AI: cosmic damage no longer makes zombies bite back.
- **DP** Legendary Survival Overhaul: always hydrated (thirst effects removed); only Temperature Immunity is kept. Tough As Nails thirst removed too.

---

## [1.0.6] — 2026-11-18 · *Starburst*

### Constellations
- **DP** Much **bigger stars**, thicker links, and each star appears with a **flash and a burst of sparkles**.

### Stellar Breath
- **DP** Charging now shows sparkles **converging into one point** at your hand, in your class colours.

### Interface
- **RP** Fixed: the Celestial Sigil diagram showed an empty box (the image was wider than Minecraft allows for a font glyph).

### Publishing
- Versions are now published as **beta** on CurseForge and Modrinth.

---

## [1.0.5] — 2026-11-18 · *Drifting Light*

### Fixes
- **DP** Black Hole and White Hole follow your aim smoothly again (they were updated every other tick since 1.0.3).
- **RP** Orbs are translucent again and their cores animate again (the 1.0.4 cutout test had flattened them).

### Constellations
- **DP** The constellation frame now lies **flat (horizontal)** around the target, at mid-height.

### Stellar Magnetism
- **DP** No more orbit: items **glide slowly and smoothly** to you with a trail of custom sparkles.
- **DP** Several Surfers: the **highest Rank** wins the item; at equal Rank, the **closest** one.

### Compatibility
- **DP** Immune to temperature from **Legendary Survival Overhaul**, **Tough As Nails** and **Cold Sweat** (when installed).

### Visuals
- **DP** Every vanilla particle of the origin is replaced by **custom particles** (sparkles and wisps).
- **RP** Softer Rank stars on the astrolabe.
- **RP** New **Celestial Sigil diagram** built from the real HUD, with the legend placed below it.

---

## [1.0.4] — 2026-11-18 · *Little Star*

### Body & survival
- **DP** The Surfer is now **25% smaller** (hitbox, eyes and collisions follow).
- **DP** **Starlight Veil**: projectile damage -40% before Rank 3, -25% until Rank 7, then -15%.
- **DP** **Dodging burns nearby projectiles** (tridents and enchanted weapons just drop).
- **DP** Low Grace no longer gives **Darkness**: a soft **starglow** follows you underground and in the Nether.
- **DP** No friendly fire: villagers, wandering traders, golems, allays, animals and tamed pets are never hurt or caught by your powers (also MineColonies, MCA Reborn and Guard Villagers when installed).

### Movement
- **DP** Climb and dive much faster while surfing (look up/down, or Jump/Sneak).

### Stellar Magnetism
- **DP** Items now **spiral around you ~3 times** before reaching you, leaving a trail of sparkles.

### Interface
- **RP** Astrolabe: the 10 Rank stars are now big, clear crosses when lit, small dim points when not.

### Visuals
- **RP** Test: cosmic effects now use **cutout** rendering, so water and glass stay visible behind them. Edges are sharper; orb shells and the beam haze stay soft.

### Debug & distribution
- **DP** `/function stlboy:debug/rank_up`: +1 Rank instantly, no offering needed.
- New **NeoForge mod jar** (datapack + resource pack in one file).

---

## [1.0.3] — 2026-11-18 · *Old Ruins*

### Constellations
- **RP** Fixed: the constellation animation broke in 1.0.2 (links grew backward). Links stretch from one star to the next again.

### Cosmic forces
- **DP** Wormhole, Rank 10: the exit mouth is gone. Stepping into the heart of your Wormhole takes you **home with your allies** (Ring Blessing, within 10 blocks), **once per Minecraft day**. The remaining time is shown if you try too early.
- **DP** New skill **Event Horizon** (Rank 7, after Nova Stun): your Wormhole swallows nearby projectiles. Projectiles of Stellar Surfers pass through; tridents and enchanted thrown weapons simply **drop to the ground** instead of being destroyed.
- **DP** Magnetised items now leave small sparkles as they fly to you.

### Stellar Breath
- **DP** New skill **Light Curtain** (Rank 4, after the Breath's range skill): the beam destroys the projectiles it crosses (same exceptions as Event Horizon).
- **DP/RP** The HUD now shows the Breath's cooldown.

### Trials
- **DP** Trial shrines are now **overgrown ruins**: collapsed deepslate arch, moss, cyan flowers and a column of light ringed with oxidised copper.

### Interface
- **DP/RP** Gravity Sense and Stellar Magnetism moved into **Graviton**; new custom icons for every Graviton badge.
- **DP/RP** The origin screen shows an **annotated diagram of the Celestial Sigil**.
- **DP** Lighter HUD: class colours are computed once instead of every tick, fewer per-tick checks.

### Debug
- **DP** `/function stlboy:debug/trials`: clickable menu to start any trial, build its shrine, validate it, abort it or forget every trial.

---

## [1.0.2] — 2026-11-15 · *Clear Sky*

### Constellations
- **DP/RP** Constellations now form a clear **frame around the target, facing you**, readable even from far away.
- **RP** Links now stretch smoothly from one star to the next (they used to grow from the middle).
- **DP/RP** Stars, links and their twinkle take the **colours of your class**.

### Stellar Breath
- **DP** A double helix of light now spirals along the beam: the beam has volume from every angle.
- **DP** Fixed: the Breath now hurts the **Ender Dragon**.

### Cosmic forces
- **DP** Casting a Wormhole no longer throws you through its mouth: you must step out of a mouth before you can use it.
- **DP** Rank 10 Wormhole travel loads the arrival area just long enough to arrive (5 s), in any dimension.
- **DP** The Ender Dragon can no longer push your orbs around.
- **DP** Orbs keep their nature in every class colour: the Black Hole's heart stays dark, the White Hole's heart stays white.
- **DP** Air Anchor, Black Hole, White Hole and Wormhole are now presented together in **Graviton**.

### Movement
- **DP** Upward dodge is half as strong.
- **DP** No more star particles in your face when dodging backward.

### Progression & balance
- **DP** Astral Body: safe fall bonus replaced by **-20% collision damage** at Ranks 2 and 6.
- **DP** Eyes of Ender are no longer cosmic food (you need them to find the End).
- **DP** End gateways now carry a Surfer through, even though you cannot throw pearls.
- **DP** Magnetised items now fly in a wider curve.

### Interface
- **DP/RP** One clear message when you are too hungry for your powers — Star Shards still work.
- **RP** The origin screen now explains the custom HUD.
- **RP** Skill descriptions show their numbers again in the skill tree (badges keep them too).
- **RP** Drifting is no longer mentioned in Celestial Surf.

---

## [1.0.1] — 2026-11-14 · *Steady Light*

### Stellar Breath
- **DP/RP** First person: the beam now follows your gaze perfectly, flowing from your side to the exact point you aim at. The impact and its shockwave follow your cursor too.
- **DP** Other players see your beam and its impact locked to your aim.
- **DP** The beam now bursts out of your hand when it starts and folds back into it when it ends.
- **DP** A heavier, more impactful sound when you fire.
- **DP** After you release it, Stellar Breath needs 2 s to gather again (a soft chime tells you when it is ready).

### Constellations
- **DP** Constellations are now twice the size of their target.
- **DP** The 4th star now lights up on the HUD. A 0.25 s pause separates each constellation from the next, so they never overlap.

### Movement
- **DP** Double-tap Jump to dodge upward.
- **DP** Climbing and diving are slightly faster.
- **DP** The surf mini-boost is now a discreet ripple, without the flash.
- **DP** You always rise back into the air when you spawn or respawn, even under a low ceiling.
- **DP** Hitting a surface now hurts in a… stranger way.

### Cosmic forces
- **DP** Wormhole: creatures inside barely see beyond themselves, players inside are blinded.
- **DP** Wormhole, Rank 10: a new secret awaits at its heart.
- **DP** Stasis is replaced by Deflection: your White Hole sends projectiles back, as yours.
- **DP** Horizon Bane now also works inside your White Hole.

### Progression & balance
- **DP** New passive Astral Body: every Rank makes you a little stronger (speed, health, safe fall, luck, reach).
- **DP** Stardust now only comes from kills made with your cosmic powers.
- **DP** Cosmic damage no longer stacks freely: several cosmic hits on the same target within 0.2 s are weakened (also between Surfers in multiplayer). Completed constellations are never weakened.
- **DP** Custom items (ring, offerings) are no longer treated as cosmic food.
- **DP** Star Shards ignore your own orbs (another Surfer's orbs are still fair game).

### Interface
- **DP** HUD: ready-made positions (top / middle / bottom) and a Minimal mode — `/trigger stlboy.hud`.
- **RP** Skill tree: excluded skills are marked in red.
- **RP** Every power keeps its poetic line as description; numbers, costs and ranks moved to its badges.
- **RP** New texts for the new skills and passives (English / Français).

### Fixes
- **DP** Travelling from one Wormhole mouth to the other now works (the function failed to load).
- **DP** A target could stop gaining stars if it left the beam right after a constellation.
- **DP** Beam pieces no longer stay behind if a Surfer disconnects while firing.
- **DP** In multiplayer, a Surfer can no longer catch another Surfer's beam.

---

## [1.0.0] — 2026-11-14 · *First Light*

First public release.

- A new origin for Origins (NeoForge 1.21.1): surf the sky, live on starlight, grow through 10 ranks.
- Stellar Breath and its constellations.
- Three cosmic forces and a few secrets for those who combine them.
- A skill tree with five star oaths — the choice is final.
- Your colours follow your oath (HUD, beam, orbs, trail).
- Multiplayer support for up to five Surfers.
- English and French translations.
