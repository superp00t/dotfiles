-- See https://wiki.hypr.land/configuring/core/rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name           = 'suppress-maximize-events',
    match          = { class = '.*' },

    suppress_event = 'maximize',
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name     = 'fix-xwayland-drags',
    match    = {
        class      = '^$',
        title      = '^$',
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = 'move-hyprland-run',
    match = { class = 'hyprland-run' },

    move  = '20 monitor_h-120',
    float = true,
})

hl.window_rule({
    match = { class = '^(window-switcher)$' },
    float = true,
    center = true,
    pin = true,
    border_size = 0,
})

hl.window_rule({
    name = 'gamescope-owns-the-screen',
    match = { class = '^gamescope$' },
    float = true,
    size = { 'monitor_w', 'monitor_h' },
    move = { 0, 0 },
    suppress_event = 'fullscreen maximize fullscreenoutput',
    no_anim = true,
    no_blur = true,
    no_dim = true,
    immediate = true,
})
