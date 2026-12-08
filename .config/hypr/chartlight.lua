-- Chartlight for Hyprland's native Lua configuration.
--
-- Copy this file to ~/.config/hypr/chartlight.lua and add this line to
-- ~/.config/hypr/hyprland.lua:
--
--   dofile(os.getenv("HOME") .. "/.config/hypr/chartlight.lua")
--
-- It uses only Hyprland's own hl.* API. The commands below must find
-- chartlight on Hyprland's PATH. If it was installed into ~/.local/bin and
-- that directory is not on Hyprland's PATH, replace chartlight with its full
-- path.

-- At login, start or stop the filter for the current schedule window. The
-- schedule timer (chartlight-schedule.timer) keeps it in step afterwards.
hl.on("hyprland.start", function()
  hl.exec_cmd("chartlight schedule apply")
end)

-- SUPER+R switches the filter on or off. If SUPER+R is already bound, unbind
-- it first (hl.unbind("SUPER + R")) or pick another key.
hl.bind("SUPER + R", hl.dsp.exec_cmd("chartlight filter toggle"), {
  description = "Red light toggle",
})

-- Hyprland 0.55 and newer: fullscreen content can bypass the colour matrix on
-- Hyprland 0.52 and newer. Uncomment the block below to keep the filter in
-- fullscreen; it changes how Hyprland handles colour management, so opt in
-- deliberately.
-- hl.config({
--   render = {
--     non_shader_cm_interop = 1,
--   },
-- })
