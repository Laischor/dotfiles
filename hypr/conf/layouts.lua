-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/

hl.config({
    dwindle = {
        -- pseudotile wurde aus den dwindle-Optionen entfernt (0.56).
        -- Pseudotiling gibt es nur noch als Dispatcher: bind = SUPER + P, pseudo
        preserve_split = true, -- you probably want this
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/
hl.config({
    master = {
        -- new_status = "master",
    },
})
