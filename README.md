<img align='center' src='./gh-assets/logo.svg' alt='Amilia' width='430'>

# Amilia
Version 0.1.0

> [!IMPORTANT]
> Amilia is the second version of [Amiya](https://github.com/0jewell/amiya/). It keeps the same general goal of building reusable Roblox UI, but with a new structure and a Vide-based implementation.

## Info
Amilia is a typed sci-fi UI component pack for Roblox built with [Vide](https://github.com/centau/vide).

## Installation

- Pesde:
```sh
pesde add 0jewell/amilia
```

## Usage

Requiring the library

```luau
local amilia = require(path.to.amilia)
```

Creating a simple window

```luau
local window = amilia.window {
    Size = UDim2.fromOffset(260, 180),

    amilia.topbar {
        title = 'Inventory'
    },

    amilia.text {
        Text = 'Hello from Amilia'
    }
}
```

Using a draggable window

```luau
local vide = require(path.to.vide)
local amilia = require(path.to.amilia)

local position = vide.source(UDim2.fromOffset(280, 120))

local panel = amilia.draggable_window {
    title = 'Downloads',
    position = position,

    amilia.text {
        Text = 'Drag me by the top bar.'
    }
}
```

Switching theme at runtime

```luau
amilia.theme.set(amilia.theme.themes.light)
amilia.theme.set(amilia.theme.themes.dark)
```

Using the navbar

```luau
local vide = require(path.to.vide)
local amilia = require(path.to.amilia)
local icons = require(path.to.icons)

local selected = vide.source(1)

local navbar = amilia.navbar {
    selected = selected,
    items = {
        { icon = icons.home },
        { icon = icons.sliders },
        { icon = icons.info },
    }
}
```

## License
MIT License.

## Author
0jewell