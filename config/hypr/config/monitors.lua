-- Monitor wiki https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Example: output can be found with hyprctl monitors. Edit variables.lua for the monitor outputs instead of here directly
-- hl.monitor({
--     output    = "MONITOR1",
--     mode      = "1920x1080@60",
--     position  = "0x0",
--     scale     = "1",
-- })

hl.monitor({
	output = MONITOR1,
	mode = "highrr",
	cm = "srgb",
	position = "0x0",
	scale = "auto",
})

hl.monitor({
	output = MONITOR2,
	mode = "preferred",
	cm = "auto",
	position = "2560x0",
	scale = "auto",
})

hl.monitor({
	output = MONITOR3,
	mode = "preferred",
	cm = "auto",
	--position  = "auto",
	position = "2880x-1080",
	scale = "auto",
})
