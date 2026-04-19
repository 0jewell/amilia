local assets = require('../modules/assets')

local vide = require('../../roblox_packages/vide')
local create, indexes, changed = vide.create, vide.indexes, vide.changed
local source, effect, derive = vide.source, vide.effect, vide.derive

local delta = require('./delta')
local stroke = require('./stroke')
local image = require('./image')
local grid = require('./grid')
local container = require('./container')

local theme = require('../modules/theme')

local CELL_SIZE = 50
local PULSE_SPEED = 0.45
local PULSE_STEPS = 4

local function random(index: number, seed: number)
    return (math.sin(index * 12.9898 + seed * 78.233) * 43758.5453) % 1
end

local function tiny_square(size: UDim2, index: number)
    local color = source(Color3.new())

    local phase = random(index, 1) * math.pi * 2
    local speed = PULSE_SPEED * (0.7 + random(index, 2) * 0.9)
    local bias = random(index, 3) * math.pi * 2
    local mix = 0.2 + random(index, 4) * 0.35

    return create 'Frame' {
        Name = 'TinySquare',
        Size = size,
        BackgroundTransparency = 0.95,
        BackgroundColor3 = color,

        stroke {
            Color = theme.color(theme.tokens.stroke_primary),
            BorderStrokePosition = Enum.BorderStrokePosition.Inner,
            Thickness = 0.5,
            Transparency = 0.95
        },

        image {
            Image = assets.white_squares,
            ImageColor3 = theme.color(theme.tokens.tile_image),
            ImageTransparency = 0.95,
            ScaleType = Enum.ScaleType.Tile,

            Size = UDim2.fromScale(1, 1)
        },

        effect(function()
            delta()

            local t = os.clock()
            local wave_a = math.sin(t * speed + phase)
            local wave_b = math.sin(t * (speed * 0.55) + bias)
            local raw_shade = 0.5 + (wave_a * (1 - mix) + wave_b * mix) * 0.5
            local shade = math.round(raw_shade * PULSE_STEPS) / PULSE_STEPS
            color(Color3.new(shade, shade, shade))
        end)
    }
end

local function square_count(size: Vector2)
    local columns = math.max(1, math.ceil(size.X / CELL_SIZE))
    local rows = math.max(1, math.ceil(size.Y / CELL_SIZE))

    return columns * rows
end

local function tiled_squares()
    local absolute_size = source(Vector2.zero)

    local cells = derive(function()
        local count = square_count(absolute_size())
        local items = table.create(count)

        for index = 1, count do
            items[index] = index
        end

        return items
    end)

    return container {
        Name = 'TiledSquares',

        grid {
            CellSize = UDim2.fromOffset(CELL_SIZE, CELL_SIZE),
            CellPadding = UDim2.fromOffset(0, 0),
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder
        },

        indexes(cells, function(cell, index)
            return tiny_square(UDim2.fromOffset(CELL_SIZE, CELL_SIZE), index)
        end),

        changed('AbsoluteSize', absolute_size),
    }
end

return tiled_squares