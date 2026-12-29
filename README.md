# Rm-skin
> This is a fork of [gibgib1212/Rm-skin](https://github.com/gibgib1212/Rm-skin) (ver 0.2.7.c), modified by [signoiidx](https://github.com/signoiidx) since December 2026 to support beatoraja 0.8.9 / 0.9.0. Please report problems of this version to [signoiidx/Rm-skin](https://github.com/signoiidx/Rm-skin), not to the original author. See `readme.txt` for the changes.

##### This is simple dark skin for beatoraja inspired by Retsukiya's "R-skin".

## Features
- This skin is equivalent to the **"R-skin"** standard.
- **The width and height of notes** can be changed freely.
- **The size and color scheme of the bombs** can be freely changed.
- **The Fast/Slow threshold** (the interval in milliseconds during which Fast/Slow is hidden) can be freely changed.
  - Set "Fast/Slow Threshold" to "Custom". On beatoraja 0.9.0 or later, change the value in the skin setting screen. On older versions, edit `customize/CUSTOMIZE.lua`.
  - The default follows the PGREAT window of the judge rule in use: beatoraja, Lunatic Rave 2, Pulsus or Angolmois (rules other than beatoraja need beatoraja 0.9.0 or later).
- **Fast/Slow of keys and scratch** can be shown separately on 5key / 7key (beatoraja 0.9.0 or later). Set "Fast/Slow Key & Scratch" to "Split". Move the scratch side with "F/S Scratch Position", and change its image ("S-FAST" / "S-SLOW") with "Fast/Slow: Scratch Character".
- **Lane pattern of RANDOM** can be shown under "OPTION" (beatoraja 0.9.0 or later). Set "Random Pattern" to "On". The numbers are the original keys, in the order of the lanes, and their colors follow the selected note images ("#rrggbb" at the end of the file name). Nothing is shown for options without a fixed pattern, such as S-RANDOM. Move it with "Random Pattern Position".
- **Best record** (lamp, min BP, max combo, play count, clear count) can be shown above "HI-SPEED" (beatoraja 0.9.0 or later). Set "Best Record" to "On". The current play is not included. Nothing is shown on builds of 0.9.0 made before December 22, 2026, which do not have the required functions. Move it with "Best Record Position".
- **Presses and Fast/Slow of each lane** can be shown (beatoraja 0.9.0 or later). Set "Key Log" to "Lane Top" (number of presses, and the ratio of Fast to Slow) or "BGA" (Fast and Slow as a ratio to the presses, the full height is 50%). PGREAT is not included in Fast/Slow. Move it with "Key Log Position".
- **Judge rule** in use (beatoraja, Lunatic Rave 2, ...) can be shown (beatoraja 0.9.0 or later). Set "Judge Rule" to "On". Move it with "Judge Rule Position".
- **Warning of missing sound / BGA files** can be shown (beatoraja 0.9.0 or later). Set "Missing Files Warning" to "On". It appears only when files are missing. Move it with "Missing Files Warning Position".
- **Practice setting screen** has its own design with the judges of the last play and a graph (beatoraja 0.8.9 or later). The values can also be clicked: the left half is previous, the right half is next. Set "Practice Screen" to "Default" to use the screen of beatoraja. Move it with "Practice Screen Position".
- **Characters that the fonts of the skin do not have** (Ⅱ, ♪, ∞ and so on) are shown with VL Gothic, which comes with beatoraja (beatoraja 0.8.9 or later). Put the skin folder directly in the `skin` folder of beatoraja.
  - On beatoraja 0.9.0 or later, you can also show Hangul, simplified Chinese and so on by putting fonts that have them (for example, IBM Plex Sans KR) in the `font` folder of beatoraja.
- In addition to **7-key**, **5-key** and **9-key** are supported.

## About Licenses
- Files with the prefix "!" : ["Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International (CC BY-NC-ND 4.0)"](https://creativecommons.org/licenses/by-nc-nd/4.0/deed.en "CC BY-NC-ND 4.0")
   - "Rm-skin-main/parts/!_bomb/..."
     - ".../!_x150%_Aqua_clear_ring_SCUROed.png"
     - ".../!_x150%_Blue_clear_ring_SCUROed.png"
     - ".../!_x150%_Purple_clear_ring_SCUROed.png"
     - ".../!_x150%_Red_clear_ring_SCUROed.png"
     - ".../!_x150%_White_clear_ring_SCUROed.png"
     - ".../!_x150%_Yellow_clear_ring_SCUROed.png"
     - ".../!_x150%_Aqua_ECFN_Default.png"
     - ".../!_x150%_Blue_ECFN_Default.png"
     - ".../!_x150%_Purple_ECFN_Default.png"
     - ".../!_x150%_Red_ECFN_Default.png"
     - ".../!_x150%_White_ECFN_Default.png"
     - ".../!_x150%_Yellow_ECFN_Default.png"
   - "Rm-skin-main/parts/!_common/..."
     - ".../!_alt_image.png"
     - ".../!_info_system.png"
     - ".../!_play_system.png"
     - ".../!_score_system.png"
   - "Rm-skin-main/parts/!_mascot/..."
     - ".../!_Default.png"
     - ".../!_Default_Inverted.png"
- Other Files : ["GNU General Public License v3.0 (GPLv3)"](https://choosealicense.com/licenses/gpl-3.0/ "GPLv3")
- Also, please refer to the license included with the fonts for information on font handling.
   - "Rm-skin/_license/font_License/..."

## Sample Movie

 [Judge : Type A / 7key-Left / -Right](https://www.youtube.com/watch?v=pqbMGWq4SSE "Sample Movie1")

 [Judge : Type C / 5key / 9key](https://www.youtube.com/watch?v=UInLj27s08A "Sample Movie2")

\* This Sample Movie is an early version. Some of them may differ from the current specifications.

## Description for "Adjusted cover"

[Sample Movie](https://www.youtube.com/watch?v=6HqDn00ie58 "Sample Movie3")

~~"Adjusted Lanecover" is a function that automatically adjusts lane cover in response to changes in BPM.~~
~~Turning on "Hiddencover" and setting HS-Fix to "MAINBPM" or "MAXBPM" will enable this function.~~

Implemented in the game itself.

## Sample Picture

![SAMPLE1](_image/SAMPLE1.png)

![SAMPLE2](_image/SAMPLE2.png)

## Other

- How to use : Property

![DISCRIPTION1](_image/How_to_use_Property.png)

- How to use : CUSTOMIZE.lua

![DISCRIPTION2](_image/How_to_use_CUSTOMIZE.png)