# Phonk — Design Rationale

## Visual Direction

**Phonk** fuses 1990s Memphis bootleg cassette tapes, midnight JDM drift culture, and cursed VHS NightShot camcorder optics while deliberately steering clear of cliché synthwave pink and flat neutral charcoal. The Base24 palette was discovered with Moodring Opal 1.5 against a 113-theme workspace gap map, landing on an unoccupied dark territory: deep **Bruised Eggplant** (`#170C28`) surfaces electrified by **NightShot Volt** (`#4AFF3B`) and **Exhaust Backfire** (`#FF8C2B`), anchored by **Bootleg Flyer** (`#F0ECE1`) paper text and **Brake Crimson** (`#FF3D54`) accents.

## Material Palette & Surface Hierarchy

- **Neutral ramp (`base11` → `base07`):** Five distinct bruised-eggplant elevation steps (`#0B0514` Dead Tape Void, `#11081E` Sub-Bass Shadow, `#170C28` Midnight Ground, `#261840` Concrete Deck, `#3B2878` Tape Bleed indigo selection) keep panels, popups, and active selections unmistakably separated.
- **Legibility & contrast targets:**
  - Primary foreground (`#F0ECE1`) over Midnight Ground (`#170C28`): `15.9:1`
  - Selected white (`#FFFFFF`) over Tape Bleed (`#3B2878`): `10.1:1`
  - Secondary / Xerox Toner (`#B8B0C8`): `8.7:1`
  - Muted / Cassette Hiss (`#685B86`): `3.06:1` (intentionally subdued comment voice right on the `~3.0:1` house target)
  - All chromatic accents (`#FF3D54`, `#FF8C2B`, `#E2DF34`, `#4AFF3B`, `#3ADBE8`, `#4FA6FF`, `#9E7BFF`) clear `≥ 5.4:1` over `#170C28`, and every Base24 bright companion (`base12`–`base17`) is strictly brighter than its normal counterpart.

## Window chrome

- **Hyprland borders:** A `45°` active gradient sweeping from NightShot Volt (`#4AFF3B`) into Exhaust Backfire (`#FF8C2B`), paired with crisp `3px` corners, subtle blur noise (`0.045`), and a tight `driftSnap` bezier curve.

## Wallpapers and motion

Each still shares its composition and lighting cues with the opening frame of its loop. A restrained Chromoth grade keeps the original texture visible in the shadows. The rooftop, garage and underpass use separate character cels, with the original ink sampled directly for the 4K stills.

The rooftop, garage and underpass use a shallow camera arc with the character in focus. A fixed crop leaves room for the parallax at both edges. The shadow and reflection stay anchored to the boots. Short camera vibrations follow a four-bar bass pattern at 120 BPM. Each impact moves the finished frame as a unit, with the strongest kicks in the garage. In the garage, the wall and tool chest remain visible through the gap under the Skyline’s wing. Warm headlights sweep across the car, the character and the floor as the green shop light recovers from a brief dip. The other three scenes use a fixed camera. Rain catches the streetlamps, tire spray arcs away from the rear wheel, and smoke picks up the color of nearby lights. The wheels on the mountain road share the same projected five-spoke design, with separate rotation rates and stationary rim highlights. In the cockpit, the meter follows a programmed four-bar pattern. Passing lights change the brightness of existing highlights on the windshield and cassette shell. Only the small moving drops refract the glass.

The oMorph scenes render at 2560×1440 and 30 fps. The 135-frame intro uses the last 4.5 seconds of the rooftop scene with a separate ignition sequence. Its final frames run at normal exposure before the eight-second loop starts.
