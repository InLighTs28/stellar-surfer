### Datapack 1.2.10
#### Fixes
- **No more "Stunned" in mid-air.** The surf crash compared the speed you asked for with the distance the server saw you travel. When the server lagged ("Can't keep up", heavy modpacks, chunk loading), your position froze for a few ticks on its side and the surf thought you had hit a wall. Now a crash also needs a real block touching you on the side you are surfing toward (wall, tree, ceiling, ground when diving). Grazing a wall sideways or skimming the ground no longer counts either.
