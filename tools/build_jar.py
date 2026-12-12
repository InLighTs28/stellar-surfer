"""Build the NeoForge mod jar: datapack data/ + resource pack assets/ in one file, plus the compiled client visual layer.
Usage: python build_jar.py <datapack dir> <resourcepack dir> <logo.png> <version> <out.jar> [classes dir]
Without a classes dir the jar has no code (lowcodefml); with it, it is a javafml mod (see build_mod.py)."""
import os, sys, zipfile, json
dp, rp, logo, ver, out = sys.argv[1:6]
classes = sys.argv[6] if len(sys.argv) > 6 else None
VISUALS = len(sys.argv) > 7 and sys.argv[7] == "visuals"   # client add-on for the datapack version: code only
TOML = f'''modLoader="{'javafml' if classes else 'lowcodefml'}"
loaderVersion="[1,)"
license="All Rights Reserved"
issueTrackerURL="https://github.com/InLighTs28/stellar-surfer/issues"

[[mods]]
modId="stellar_surfer"
version="{ver}"
displayName="Stellar Surfer"
logoFile="stellar_surfer.png"
authors="InLighTs"
displayURL="https://github.com/InLighTs28/stellar-surfer"
description=\'\'\'Fall from the stars, ride the endless sky and bend gravity to your will: a new origin for Origins.
Datapack and Cosmic Visuals resource pack bundled in one mod, plus a client visual layer (constellation skill tree, glowing orbs). Do not install the separate zips with this jar.\'\'\'

[[dependencies.stellar_surfer]]
modId="minecraft"
type="required"
versionRange="[1.21.1,1.22)"
ordering="NONE"
side="BOTH"

[[dependencies.stellar_surfer]]
modId="origins"
type="required"
versionRange="*"
ordering="AFTER"
side="BOTH"

[[dependencies.stellar_surfer]]
modId="apoli"
type="required"
versionRange="*"
ordering="AFTER"
side="BOTH"
'''
if VISUALS:
    TOML = f'''modLoader="javafml"
loaderVersion="[1,)"
license="All Rights Reserved"
issueTrackerURL="https://github.com/InLighTs28/stellar-surfer/issues"

[[mods]]
modId="stellar_surfer"
version="{ver}"
displayName="Stellar Surfer Visuals"
logoFile="stellar_surfer.png"
authors="InLighTs"
displayURL="https://github.com/InLighTs28/stellar-surfer"
displayTest="IGNORE_ALL_VERSION"
description="Client add-on for the DATAPACK version of Stellar Surfer: constellation skill tree, Stellar Surfer skin of the Origins window, glowing orbs. Needs the Stellar Surfer datapack and resource pack. Do not install it with the all-in-one Stellar Surfer mod."

[[dependencies.stellar_surfer]]
modId="minecraft"
type="required"
versionRange="[1.21.1,1.22)"
ordering="NONE"
side="CLIENT"

[[dependencies.stellar_surfer]]
modId="origins"
type="required"
versionRange="*"
ordering="AFTER"
side="CLIENT"

[[dependencies.stellar_surfer]]
modId="apoli"
type="required"
versionRange="*"
ordering="AFTER"
side="CLIENT"
'''
META = {"pack": {"description": "Stellar Surfer " + ver, "pack_format": 48, "supported_formats": [34, 48]}}
n = 0
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
    z.writestr("META-INF/MANIFEST.MF", "Manifest-Version: 1.0\r\nImplementation-Title: stellar_surfer\r\nImplementation-Version: " + ver + "\r\n\r\n")
    z.writestr("META-INF/neoforge.mods.toml", TOML)
    if not VISUALS: z.writestr("pack.mcmeta", json.dumps(META, indent=1))
    z.write(logo, "stellar_surfer.png")
    if classes:
        for d, _, fs in os.walk(classes):
            for f in fs:
                p = os.path.join(d, f)
                z.write(p, os.path.relpath(p, classes).replace(os.sep, "/"))
    # with code, the resource pack is a built-in pack (resourcepacks/cosmic_visuals) that the mod puts on top of the list
    rp_prefix = "resourcepacks/cosmic_visuals/" if classes else ""
    if classes and not VISUALS:
        z.writestr(rp_prefix + "pack.mcmeta", open(os.path.join(rp, "pack.mcmeta"), encoding="utf-8").read())
        if os.path.exists(os.path.join(rp, "pack.png")): z.write(os.path.join(rp, "pack.png"), rp_prefix + "pack.png")
    for base, top, prefix in (() if VISUALS else ((dp, "data", ""), (rp, "assets", rp_prefix))):
        root = os.path.join(base, top)
        for d, _, fs in os.walk(root):
            for f in fs:
                p = os.path.join(d, f)
                rel = os.path.relpath(p, base).replace(os.sep, "/")
                # the mod skins the Origins window for Stellar Surfer only (Java), so it skips the pack's global reskin
                if classes and rel.startswith("assets/origins/textures/gui/choose_origin/"): continue
                # the mod opens its own Java skill screen on Apoli's skill tree key: the datapack's K power (which blocks
                # that key to open the Stellar Path gui) becomes an inert stub, so the origin still finds the power
                if classes and rel == "data/stlboy/powers/path_key.json":
                    z.writestr(prefix + rel, json.dumps({"type": "apoli:resource", "hidden": True, "min": 0, "max": 1,
                                                         "start_value": 0, "hud_render": {"should_render": False}}, indent=1)); n += 1
                    continue
                z.write(p, prefix + rel); n += 1
print(os.path.basename(out), n, "files", os.path.getsize(out) // 1024, "KB")
