# AGENTS.md

Play skin for [beatoraja](https://github.com/exch-bms2/beatoraja), written in Lua. This is a fork of [gibgib1212/Rm-skin](https://github.com/gibgib1212/Rm-skin). Open issues and pull requests on `signoiidx/Rm-skin`, not on the original.

## Structure

- `play.lua` : the whole skin. `play5main.luaskin`, `play7main.luaskin` and `play9main.luaskin` load it for each key mode.
- `customize/` : files edited by users. Do not change their defaults without a reason.
- `parts/`, `font/` : images and fonts. `_license/` : licenses.
- `tests/` : Lua tests. `tests/bms/` : charts to check the skin in the game.

## Tests

Run every test from the root of this repository. Only Java 17+ and `beatoraja.jar` are needed.

```sh
for t in tests/*.lua; do
  [ "$t" = tests/helper.lua ] || java -Dfile.encoding=UTF-8 -cp /path/to/beatoraja.jar lua "$t" || echo "NG: $t"
done
```

- `tests/helper.lua` loads the skin with a fake `main_state`. Add or update a test when you change a behavior.
- The tests do not draw anything. Check changes of the appearance in the game, on 5key, 7key and 9key.
- Autoplay, practice and courses always use the judge rule of beatoraja, and autoplay has no Fast/Slow. Use normal play to check them.

## Rules for the code

- **Local variables**: the top level of `play.lua` and `main()` are at the limit of Lua (200 for each function). One more `local` breaks the skin. Put new constants and functions in the `extension` table, outside `main()`, and pass what they need as arguments.
- **Option and offset IDs**: users' settings are saved with them. Add new IDs after the last one. Never change or reuse an ID, and do not rename options.
- **Versions**: beatoraja 0.8.9 and 0.9.0 are supported. `skin_config.number` is `nil` before 0.9.0. Check that a new function of `main_state` exists before you call it. A feature that is not available must show nothing, without an error.
- **Defaults**: a new display is `Off` by default, so that an update does not change the screen of users.
- **Images not saved yet**: beatoraja chooses a random file for an image item that the user has not saved. Handle it in the skin when the choice matters (see the scratch image of Fast/Slow).
- **Note images**: the `#rrggbb` at the end of the file name is used as the color of the lane.
- Indent with tabs.

## Licenses

- Do not edit files that start with `!`. They are CC BY-NC-ND 4.0 (no derivatives). The other files are GPLv3.
- Do not add images taken from commercial games.

## Changes and releases

- Write commit messages in English, one line in the imperative form, with one purpose for each commit.
- Write changes for users in `readme.txt` (history) and `README.md` (features).
- The version is in the `name` of `header` in `play.lua` and in the last `---- ver` line of `readme.txt`. `tests/version.lua` checks that they are the same.
- A release has the tag `vX.Y.Z` and the file `Rm-skin.7z`. The notes are a few bullet points in Japanese, then `***`, then the same in English. Following the original, new features and support for a new beatoraja raise the last number.
