PS2 COOP LAUNCHER  -  a GhostlyHydra production
================================================

WHAT IT IS
One app you add to Steam. It shows controller ports 1-4 (live stick / button / rumble test),
lets you pick a DONOR game (a Steam game that supports Remote Play Together, RetroArch is best)
and a GAME to actually play, then launches it in one of three ways.

BUILD IT (one time, about 2 minutes)
1. Unzip this folder anywhere (for example your Desktop).
2. Double-click BUILD.bat.
   - It searches your PC for a .NET SDK you already have (8 or newer) and uses it. It downloads nothing.
   - If you only have .NET runtimes (no SDK) it tells you, because building needs the SDK once.
3. When it says DONE, the app is at C:\PS2CoopLauncher\PS2CoopLauncher.exe and a shortcut is on your Desktop.
   If the build fails, a file C:\PS2CoopLauncher\build.log opens - send me what is in it and I will fix it.

ADD TO STEAM
Steam > Games > Add a Non-Steam Game to My Library > Browse > C:\PS2CoopLauncher\PS2CoopLauncher.exe
Then right-click it > Properties > Controller > Disable Steam Input.

YOUR LOGO (optional)
Put your GhostlyHydra logo at  C:\PS2CoopLauncher\logo.png  (PNG). It shows on the launch splash and in the header.

LAYOUT
Five tabs, nothing to scroll: Controllers (ports + other devices), Games (your library), Play (mode, options, donor),
Add-ons (DS4Windows / HidHide / Nucleus with green = found, red = missing lights) and Help.
LAUNCH is always visible at the bottom. Every button has a ? that explains it in plain words.

HOW TO USE
1. Donor game: click a Steam game in the list (RetroArch is picked for you if you own it), then its exe below.
2. Game or emulator: Browse to the .exe you want to play.
3. Mode:
   LOCAL   - starts your game directly (or Nucleus Co-op if ticked) with the pads on this PC.
   ONLINE  - swaps the donor's exe for the launcher, then starts the donor through Steam.
             The donor "runs" your game. Press Shift+Tab > Friends > Remote Play Together to invite people.
   HYBRID  - same as Online, plus Nucleus (if ticked), DS4Windows, and HidHide cloaking so local pads and
             online friends share the same session.
4. LAUNCH.
5. When you are done, press "Restore donor game" so the donor works normally again
   (Steam > Verify integrity of game files also fixes it any time).

WHAT THE SWAP DOES (safe)
- Original donor exe is renamed  <name>.exe.ps2bak  (never deleted).
- A copy of this launcher takes its place, plus a small  <name>.exe.ps2target.json  that says what to start.
- Restore puts the original back and removes the copy.
- Windows asks for admin (UAC) only when the donor lives in Program Files.

HELPERS (all optional - missing ones are skipped, buttons say Locate / Install)
- DS4Windows: makes DualShock 4 / DualSense act like Xbox pads. The launcher can find it, start it, list profiles.
- HidHide: hides the physical Sony / Nintendo pads so games only see DS4Windows's virtual pad (no double input).
  It whitelists this launcher, DS4Windows and Nucleus. It does NOT whitelist the game - on purpose, because
  a whitelisted game would see both the real pad and the virtual one.
  Turn cloaking OFF if a game supports PlayStation pads natively. "Uncloak" undoes it.
- Nucleus Co-op: tick "Use Nucleus Co-op" and LAUNCH opens Nucleus on its own (no game needed; you pick the game inside Nucleus).
  Works in Local, Online and Hybrid.

MORE DEVICES
- The OTHER INPUT DEVICES panel lists light guns (Sinden and similar), thrusters / HOTAS, wheels, pedals and the touchscreen.
- "Start these first" runs helper programs before the game, for example the Sinden light gun software.
- "Wait for controllers" (with the Players button) holds the launch until that many pads are connected - needed for Nucleus.
- Light guns act like mice. Windows merges mice into one cursor, so two guns at once only work in games or emulators that read each mouse separately.

GAME LIBRARY
- Scan my PC for games reads Steam, GOG, Epic, Ubisoft and EA installs. Add game / app puts anything else in your own list (Battle.net, Xbox, emulators, tools).
- Use selected fills in step 2. "Start via its store" opens it through Steam/Epic/Ubisoft instead.
- Two overlays at once (Steam + Discord + NVIDIA ...) is the usual crash cause. The panel shows which launchers are running.
- In Steam, right-click the PS2CoopLauncher shortcut > Properties > General and untick "Enable the Steam Overlay while in-game".
  Keep the overlay ON for your donor game: that is the one you press Shift+Tab in.

GOOD TO KNOW
- Rumble test works on XInput pads (Xbox pads, or DS4Windows's virtual pad). Raw DualShock / DualSense need DS4Windows.
- Wired / wireless is read from Windows' device history, so it is a good hint, not a guarantee.
- Remote Play guests only get what Steam gives them: virtual Xbox pads. The game must accept several of them.
- The app uses the .NET already on your PC, so it is small. The swapped donor exe is just a copy of it. Restore removes it.
- Files:  C:\PS2CoopLauncher\config.json (settings), crash.log (errors), launcher.log (what it did).
