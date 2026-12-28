# TedDev Basics

A collection of useful FiveM features built with Lua, designed to keep things simple, lightweight, and easy to maintain.

TedDev Basics brings several everyday server features together in one resource, with configurable settings and a straightforward folder structure.

## Features

- **Player IDs** – Display player IDs in-game.
- **Hands Up** – Player hands-up functionality.
- **Idle Animations** – Idle animations for players.
- **Discord Integration** – Discord-related functionality.
- **Map Blips** – Configurable map blips.
- **Vehicle Restrictions** – Control vehicle-related restrictions.
- **Player Utilities** – Additional player features and functionality.
- **Configuration** – Individual configuration files for easier management.

## Requirements

- FiveM Server
- [ox_lib](https://github.com/overextended/ox_lib)

## Installation

1. Download or clone the repository.
2. Place the `TedDev_Basics` folder inside your server's `resources` directory.
3. Make sure ox_lib is installed and started before TedDev Basics.
4. Add the following to your `server.cfg`:

```cfg
ensure ox_lib
ensure TedDev_Basics
```

5. Restart your server.

## Folder Structure

```text
TedDev_Basics/
│
├── client/
│   ├── main.lua
│   ├── handsup.lua
│   ├── player_ids.lua
│   ├── idle.lua
│   ├── discord.lua
│   ├── blips.lua
│   ├── vehicle_restrictions.lua
│   └── utils.lua
│
├── server/
│   └── main.lua
│
├── shared/
│   └── functions.lua
│
├── config/
│   ├── main.lua
│   ├── handsup.lua
│   ├── player_ids.lua
│   ├── idle.lua
│   ├── discord.lua
│   ├── blips.lua
│   └── vehicle_restrictions.lua
│
├── stream/
├── meta/
├── fxmanifest.lua
├── LICENSE
└── README.md
```

## Configuration

TedDev Basics uses separate configuration files to make customization easier.

You can manage individual features from the `config` folder without having to edit the main client or server scripts.

Available configuration files:

| File | Purpose |
|---|---|
| `main.lua` | Main resource settings |
| `handsup.lua` | Hands-up settings |
| `player_ids.lua` | Player ID settings |
| `idle.lua` | Idle animation settings |
| `discord.lua` | Discord settings |
| `blips.lua` | Map blip settings |
| `vehicle_restrictions.lua` | Vehicle restrictions |

## Performance

TedDev Basics is designed with server performance in mind.

- Lightweight client-side processing.
- Reduced unnecessary loops.
- Configurable features.
- Organized client and server logic.
- Minimal unnecessary resource overhead.

Actual performance depends on server configuration and enabled features.

## Compatibility

Designed for FiveM servers.

Make sure the required dependencies are installed before starting the resource.

## Support

If you encounter an issue, please open a GitHub issue with:

- A description of the problem.
- Steps to reproduce it.
- Relevant console errors.
- Your server artifact version.

## Credits

**TedDev**

FiveM Development

## License

See the [LICENSE](LICENSE) file for licensing information.
