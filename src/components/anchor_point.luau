local function anchor_point(x: number, y: number): any
    return {
        AnchorPoint = Vector2.new(x, y),
        Position = UDim2.fromScale(x, y)
    }
end

return anchor_point