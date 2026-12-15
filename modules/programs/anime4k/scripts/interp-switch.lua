-- mpv script: toggle MVUtensils frame interpolation for the Navi stack.
--
-- Keybinding: i toggles MVUtensils (CPU) <-> off. The choice persists
-- across files within one mpv session; new files start with interpolation
-- on.
--
-- The filter is defined here only (mpv.conf deliberately has no `vf`
-- line). After every change a tiny exact seek re-anchors audio: rebuilding
-- the filter chain discards frames buffered inside the VapourSynth filter,
-- which otherwise makes the video resume ahead of the audio.

local LABEL = "@mvutensils"
local FILTER = LABEL .. ":vapoursynth=~~/interpolation.vpy:buffered-frames=8:concurrent-frames=32"
local OSD_ON = "MVUtensils (CPU)"
local OSD_OFF = "off"

local state = nil -- nil until file-loaded; then true = on, false = off

local function is_active()
  local vf = mp.get_property_native("vf") or {}
  for _, f in ipairs(vf) do
    if (f.label or ""):gsub("^@", "") == "mvutensils" then
      return true
    end
  end
  return false
end

local function apply(enabled, silent)
  mp.commandv("vf", "remove", LABEL)
  if enabled then
    mp.commandv("vf", "add", FILTER)
  end
  state = enabled
  if not silent then
    mp.command("no-osd seek 0.001 exact")
    mp.osd_message("Interpolation: " .. (enabled and OSD_ON or OSD_OFF), 2)
  end
end

local function cycle()
  apply(not is_active(), false)
end

mp.add_key_binding("i", "interp-cycle", cycle)

-- Programmatic control (also used by benchmarks/bench-playback.py):
--   script-message interp-cycle        toggle MVUtensils <-> off
--   script-message interp-set <id>     mvutensils | off
mp.register_script_message("interp-cycle", cycle)
mp.register_script_message("interp-set", function(id)
  if id == "mvutensils" then
    apply(true, false)
  elseif id == "off" then
    apply(false, false)
  end
end)

-- Default filter state at file load. `silent`: no seek (nothing is
-- buffered yet) and no OSD popup while starting playback.
mp.register_event("file-loaded", function()
  if state == nil then
    state = true
  end
  apply(state, true)
end)
