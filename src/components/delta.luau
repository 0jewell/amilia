local run = game:GetService('RunService')

local vide = require('../../roblox_packages/vide')
local source = vide.source

local heartbeat = source(0)
run.Heartbeat:Connect(heartbeat)

return heartbeat