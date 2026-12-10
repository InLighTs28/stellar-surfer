### Datapack 1.2.8 "Living Sky"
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
