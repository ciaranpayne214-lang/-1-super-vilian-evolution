# Super Villain Evolution

A Roblox simulator. Design target: a villain-themed take on the "+1 Superhero Evolution"
style loop — blocky build, training-zone power stations, collectible villain units, pets,
egg hatching, worlds, rebirth, boss timer — with a matching HUD.

Status: **scaffold only.** Gameplay systems land after design sign-off.

## Layout

| Path | Rojo target | What |
|---|---|---|
| `src/shared` | `ReplicatedStorage/Shared` | modules both sides use |
| `src/server` | `ServerScriptService/Server` | authoritative game logic |
| `src/client` | `StarterPlayer/StarterPlayerScripts/Client` | HUD + input |
| `tools/rbx.mjs` | — | CLI bridge to Studio's MCP server (see `ROBLOX_MCP_SETUP.md`) |

## Toolchain (via [Rokit](https://github.com/rojo-rbx/rokit))

```bash
rokit install          # rojo, luau-lsp, selene, StyLua
rojo serve             # live-sync src/ into an open Studio place
```

Checks:

```bash
rojo build -o build.rbxlx      # compiles
selene src                     # lint
stylua --check src             # format
```

## Studio connection

Studio's built-in MCP server is wired up so Claude can run code, inspect the tree,
playtest, and screenshot. Details + the `tools/rbx.mjs` bridge usage in
[`ROBLOX_MCP_SETUP.md`](ROBLOX_MCP_SETUP.md).
