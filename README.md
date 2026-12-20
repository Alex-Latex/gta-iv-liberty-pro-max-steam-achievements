# Steam achievements in Liberty Pro Max (Mac)

**Optional** sync with Steam: if you own GTA IV on Steam, the achievements you earn playing Liberty Pro Max are also unlocked on your Steam account.

It is an extra for [Liberty Pro Max](https://github.com/Awis13/liberty-pro-max). **Made against Liberty Pro Max `main` at commit `b515cad` (after v0.7.0-beta). Status: tested by playing on an M1 Pro (macOS 27).**

## What it does

- It hooks into the project's local achievements system: each achievement the game reports is saved locally and sent to the Steam client.
- **It includes no Valve file.** It loads the `steamclient.dylib` of your own Steam install, identifies itself as app 12210 (GTA IV) and unlocks the matching achievement.
- **It never removes achievements** (it does not call `ClearAchievement`).
- It maps the game's ids to the 55 Steam achievements: 1-40 checked against the GTAMods list; 41-50 are the multiplayer (Live) ones and do not exist on Steam; 51-65 (the episodes) matched by title.
- It runs on its own thread. Unlocks that could not be sent (Steam closed) are kept in `steam_achievements_pending.txt` and sent later.
- **Off by default.** Turn it on in the launcher, Extras tab, checkbox "Steam achievements" (`GTAIV_STEAM_ACHIEVEMENTS=1`).
- A separate checkbox (also off): a macOS notification for each achievement, with the title in the Mac's language (en, es, fr, de, it, pt, ru, zh; the achievement names stay in English).
- Steam shows you as playing while the game runs. The Steam client for Mac must be open and signed in. Lines starting `steam:` in `~/Library/Logs/gtaiv.log` say what happened.

## Install (Mac)

**No game and no compiled app here.** You need your own GTA IV PC 1.0.8.0 and you build the app yourself, after applying the patch:

**Easiest:** run `./apply.sh` from this repository. It clones Liberty Pro Max and x86recomp at the tested commits, applies the patches and prints the build steps. Or do it by hand:

```bash
git clone --recurse-submodules https://github.com/Awis13/liberty-pro-max
cd liberty-pro-max
git apply /path/to/patches/liberty-pro-max.patch
```

Then build as the original project explains (Builder or `install.sh`).

## Tested

MacBook Pro M1 Pro, macOS 27. The log shows the game reporting the achievement, Steam saving it and confirming it; achievements you already had are left as they are. With an earlier version I unlocked 9 achievements and finished the story without problems.

## Not tested

- The episodes' achievements.
- Opening Steam after the game and sending the achievements earned without Steam.
- The Builder; iPad, iPhone and Apple TV (it does nothing there and was not built).

## Risks

- It calls Steam's methods **by fixed position**; a Steam client update could break it. The official Steamworks SDK would be sturdier but comes with its own license terms.
- **I don't know if Valve allows it**, which is why it is optional and "at your own risk".

## Credits and license

**Idea of syncing the game's achievements to Steam, and testing: Alex-Latex.** Base: Liberty Pro Max (Awis13, GPL-3.0); this patch is GPL-3.0. Do not publish a compiled app. Written with help from Claude (an AI assistant) and tested by playing.
