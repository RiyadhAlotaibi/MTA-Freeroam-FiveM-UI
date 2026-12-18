# MTA Freeroam, FiveM-style UI

<p>
  <img src="https://img.shields.io/badge/MTA%3ASA-resource-C8F58A?style=flat-square&labelColor=0C120E" alt="MTA:SA resource"/>
  <img src="https://img.shields.io/badge/Lua-client%20%2B%20server-C8F58A?style=flat-square&labelColor=0C120E&logo=lua&logoColor=C8F58A" alt="Lua"/>
  <img src="https://img.shields.io/badge/Arabic-supported-C8F58A?style=flat-square&labelColor=0C120E" alt="Arabic support"/>
</p>

A complete freeroam panel for **Multi Theft Auto: San Andreas** with a modern interface inspired by FiveM servers. It includes vehicle and warp tools, an animations browser, a colour picker and Arabic fonts.

<p align="center">
  <img width="32%" alt="Main panel" src="https://github.com/user-attachments/assets/1e1cbef0-3de7-4268-a16e-76094479cbce"/>
  <img width="32%" alt="Panel page" src="https://github.com/user-attachments/assets/acecf80a-3f7a-4f07-82e7-3e5ef7235ed3"/>
  <img width="32%" alt="Panel page" src="https://github.com/user-attachments/assets/7ba6e957-0397-4add-820d-64637b7adf25"/>
</p>

## Install

1. Copy this folder into `mods/deathmatch/resources/`, for example as `[gameplay]/freeroam`.
2. Stop the default `freeroam` resource if it is running, then:

   ```
   refresh
   start freeroam
   ```

## Files

| File | Role |
|:---|:---|
| `meta.xml` | Resource manifest |
| `s.lua` | Server logic |
| `z.lua`, `grids.lua` | Client panel and layout |
| `colorpicker/` | Vehicle colour picker |
| `animations.xml` | Animation list |
| `Fonts/`, `*.ttf` | Arabic and display fonts |

## Credits

Made by **TEAM-ROOT**: Riyadh Alotaibi ([@RiyadhAlotaibi](https://github.com/RiyadhAlotaibi)) and Dex.
