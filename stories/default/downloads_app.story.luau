local vide = require('../../amilia/roblox_packages/vide')
local amilia = require('../../amilia/src')
local icons = require('../../amilia/src/modules/icons')

local create = vide.create
local source, derive = vide.source, vide.derive

local function progress_item(name: string, detail: string, progress: number)
    return amilia.container {
        Size = UDim2.new(1, -20, 0, 58),

        amilia.text {
            Text = name,
            TextSize = 16,

            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.new(1, -72, 0, 18),
            AutomaticSize = Enum.AutomaticSize.None,
            TextWrapped = false,
        },

        amilia.text {
            Text = detail,
            TextSize = 13,
            TextColor3 = amilia.theme.color(amilia.theme.tokens.stroke_primary),

            Position = UDim2.fromOffset(0, 18),
            Size = UDim2.new(1, -72, 0, 16),
            AutomaticSize = Enum.AutomaticSize.None,
            TextWrapped = false,
        },

        amilia.text {
            Text = `{math.floor(progress * 100)}%`,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Right,

            Position = UDim2.new(1, -60, 0, 8),
            Size = UDim2.fromOffset(60, 18),
            AutomaticSize = Enum.AutomaticSize.None,
            TextWrapped = false,
        },

        amilia.background {
            flat = true,

            layout = {
                Position = UDim2.fromOffset(0, 40),
                Size = UDim2.new(1, 0, 0, 8),
                BackgroundTransparency = 0.72,
            }
        },

        amilia.background {
            flat = true,
            color = amilia.theme.color(amilia.theme.tokens.button_text),

            layout = {
                Position = UDim2.fromOffset(0, 40),
                Size = UDim2.new(progress, 0, 0, 8),
                BackgroundTransparency = 0.15,
            }
        }
    }
end

local function history_item(name: string, detail: string)
    return amilia.container {
        Size = UDim2.new(1, -20, 0, 42),

        amilia.text {
            Text = name,
            TextSize = 15,

            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.new(1, 0, 0, 18),
            AutomaticSize = Enum.AutomaticSize.None,
            TextWrapped = false,
        },

        amilia.text {
            Text = detail,
            TextSize = 13,
            TextColor3 = amilia.theme.color(amilia.theme.tokens.stroke_primary),

            Position = UDim2.fromOffset(0, 18),
            Size = UDim2.new(1, 0, 0, 16),
            AutomaticSize = Enum.AutomaticSize.None,
            TextWrapped = false,
        }
    }
end

local function footer_actions(left_icon: string, left_text: string, right_text: string)
    return amilia.container {
        Size = UDim2.fromOffset(308, 42),

        amilia.icon_text_button {
            icon = left_icon,
            text = left_text,

            layout = {
                Position = UDim2.fromOffset(0, 0),
                Size = UDim2.fromOffset(150, 40),
            }
        },

        amilia.button {
            text = right_text,

            layout = {
                Position = UDim2.fromOffset(158, 0),
                Size = UDim2.fromOffset(150, 40),
            }
        }
    }
end

local function story(target)
    return vide.mount(function()
        local selected = source(1)
        local window_open = source(true)
        local info_open = source(false)
        local is_light = derive(function()
            return amilia.theme.current().name == 'light'
        end)
        local status_text = derive(function()
            if selected() == 1 then
                return '3 active transfers. 1 finished item waiting for cleanup.'
            end

            return 'Recent downloads from this session and previous builds.'
        end)

        return create 'Frame' {
            Name = 'DownloadsAppRoot',
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,

            amilia.draggable_window {
                title = 'Downloads',
                flat = false,

                layout = {
                    Size = UDim2.fromOffset(450, 370),
                    Visible = window_open,
                    amilia.anchor_point(0.5, 0.5)
                },

                topbar = {
                    amilia.icon_button {
                        icon = function()
                            if is_light() then
                                return icons.moon
                            end

                            return icons.sun
                        end,
                        activated = function()
                            if is_light() then
                                amilia.theme.set(amilia.theme.themes.dark)
                                return
                            end

                            amilia.theme.set(amilia.theme.themes.light)
                        end
                    },

                    amilia.icon_button {
                        icon = icons.info,
                        activated = function()
                            info_open(not info_open())
                        end
                    },

                    amilia.icon_button {
                        icon = icons['refresh-cw']
                    },

                    amilia.icon_button {
                        icon = icons.x,
                        activated = function()
                            window_open(false)
                        end
                    }
                },

                amilia.container {
                    Name = 'Body',
                    Size = UDim2.new(1, 0, 1, 0),

                    amilia.text {
                        Text = status_text,
                        TextSize = 14,
                        TextColor3 = amilia.theme.color(amilia.theme.tokens.stroke_primary),

                        Size = UDim2.new(1, -20, 0, 20),
                        Position = UDim2.fromOffset(10, 10),
                        AutomaticSize = Enum.AutomaticSize.None,
                        TextWrapped = false,
                    },

                    amilia.container {
                        Name = 'ActivePage',
                        Size = UDim2.new(1, -20, 0, 252),
                        Position = UDim2.fromOffset(10, 40),
                        Visible = function()
                            return selected() == 1
                        end,

                        amilia.container {
                            Name = 'Content',
                            Size = UDim2.new(1, 0, 0, 190),

                            amilia.list {
                                Padding = UDim.new(0, 8)
                            },

                            progress_item('build-2026.04.20.zip', '2.4 GB - 18 MB/s', 0.82),
                            progress_item('reference-pack.mov', '844 MB - 6 MB/s', 0.37),
                            progress_item('patch-notes.pdf', 'Completed', 1),
                        },

                        amilia.container {
                            Name = 'Footer',
                            Size = UDim2.new(1, 0, 0, 52),
                            Position = UDim2.fromOffset(0, 208),

                            amilia.list {
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                VerticalAlignment = Enum.VerticalAlignment.Top,
                                Padding = UDim.new(0, 8)
                            },

                            amilia.divider {
                                Size = UDim2.new(1, 0, 0, 1)
                            },

                            amilia.container {
                                Size = UDim2.fromOffset(308, 42),

                                footer_actions(icons.pause, 'Pause All', 'Clear Finished')
                            }
                        }
                    },

                    amilia.container {
                        Name = 'HistoryPage',
                        Size = UDim2.new(1, -20, 0, 252),
                        Position = UDim2.fromOffset(10, 40),
                        Visible = function()
                            return selected() == 2
                        end,

                        amilia.container {
                            Name = 'Content',
                            Size = UDim2.new(1, 0, 0, 190),

                            amilia.list {
                                Padding = UDim.new(0, 8)
                            },

                            history_item('build-2026.04.19.zip', 'Completed - 2.4 GB - 09:41 AM'),
                            history_item('artist-pack-v7.mov', 'Completed - 844 MB - Yesterday'),
                            history_item('qa-report.pdf', 'Cancelled - 12 MB - Yesterday'),
                            history_item('weekly-backup.tar', 'Completed - 8.1 GB - Apr 18'),
                        },

                        amilia.container {
                            Name = 'Footer',
                            Size = UDim2.new(1, 0, 0, 52),
                            Position = UDim2.fromOffset(0, 208),

                            amilia.list {
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                VerticalAlignment = Enum.VerticalAlignment.Top,
                                Padding = UDim.new(0, 8)
                            },

                            amilia.divider {
                                Size = UDim2.new(1, 0, 0, 1)
                            },

                            amilia.container {
                                Size = UDim2.fromOffset(308, 42),

                                footer_actions(icons.download, 'Download Again', 'Clear History')
                            }
                        }
                    },

                    amilia.navbar {
                        selected = selected,
                        items = {
                            { icon = icons.download },
                            { icon = icons.history },
                        },

                        layout = {
                            Position = UDim2.new(0, 0, 1, -36)
                        }
                    }
                }
            },

            amilia.draggable_window {
                title = 'Transfer Info',
                flat = false,

                layout = {
                    Size = UDim2.fromOffset(220, 310),
                    Position = UDim2.fromScale(0.78, 0.5),
                    Visible = info_open,

                    amilia.anchor_point(0.5, 0.5)
                },

                topbar = {
                    amilia.icon_button {
                        icon = icons.x,
                        activated = function()
                            info_open(false)
                        end
                    }
                },

                amilia.container {
                    Size = UDim2.new(1, -20, 1, -20),
                    Position = UDim2.fromOffset(10, 10),

                    amilia.list {
                        Padding = UDim.new(0, 10)
                    },

                    amilia.text {
                        Text = 'Session',
                        TextSize = 16,

                        Size = UDim2.new(1, 0, 0, 18),
                        AutomaticSize = Enum.AutomaticSize.None,
                        TextWrapped = false,
                    },

                    amilia.text {
                        Text = 'Queue: 3 active',
                        TextColor3 = amilia.theme.color(amilia.theme.tokens.stroke_primary),
                        TextSize = 14,

                        Size = UDim2.new(1, 0, 0, 16),
                        AutomaticSize = Enum.AutomaticSize.None,
                        TextWrapped = false,
                    },

                    amilia.text {
                        Text = 'Bandwidth: 24 MB/s',
                        TextColor3 = amilia.theme.color(amilia.theme.tokens.stroke_primary),
                        TextSize = 14,

                        Size = UDim2.new(1, 0, 0, 16),
                        AutomaticSize = Enum.AutomaticSize.None,
                        TextWrapped = false,
                    },

                    amilia.divider {
                        Size = UDim2.new(1, 0, 0, 1)
                    },

                    amilia.text {
                        Text = 'Latest Event',
                        TextSize = 16,

                        Size = UDim2.new(1, 0, 0, 18),
                        AutomaticSize = Enum.AutomaticSize.None,
                        TextWrapped = false,
                    },

                    amilia.text {
                        Text = 'reference-pack.mov resumed after a temporary network stall.',
                        TextColor3 = amilia.theme.color(amilia.theme.tokens.stroke_primary),
                        TextSize = 14,

                        Size = UDim2.new(1, 0, 0, 52),
                        AutomaticSize = Enum.AutomaticSize.None,
                        TextWrapped = true,
                    },

                    amilia.divider {
                        Size = UDim2.new(1, 0, 0, 1)
                    },

                    amilia.text {
                        Text = 'Storage',
                        TextSize = 16,

                        Size = UDim2.new(1, 0, 0, 18),
                        AutomaticSize = Enum.AutomaticSize.None,
                        TextWrapped = false,
                    },

                    amilia.text {
                        Text = '12.8 GB cached locally\n1.4 GB pending cleanup',
                        TextColor3 = amilia.theme.color(amilia.theme.tokens.stroke_primary),
                        TextSize = 14,

                        Size = UDim2.new(1, 0, 0, 40),
                        AutomaticSize = Enum.AutomaticSize.None,
                        TextWrapped = true,
                    }
                }
            }
        }
    end, target)
end

return story
