-- Run from the package root: texlua tests/estop.lua
-- Copyright 2026 ROBOTIS CO., LTD.
-- SPDX-License-Identifier: Apache-2.0
-- Author: Eunsung Kim
local script = "sdcard/SCRIPTS/TELEMETRY/ROBOT.lua"
local function radio(saved, native)
  local r = { now = 0, pressed = false, stop = false, gv2 = saved,
              reads = 0, writes = 0, scans = 0, led = 0 }
  local function noop() end
  local env = setmetatable({
    io = { open = noop },
    model = {
      getGlobalVariable = function(index)
        if index == 0 then return -100 end
        assert(index == 1)
        r.reads = r.reads + 1
        return r.gv2
      end,
      setGlobalVariable = function(index, fm, value)
        assert(index == 1 and fm == 0)
        r.writes = r.writes + 1
        r.gv2 = value
      end,
    },
    getTime = function() return r.now end,
    getSwitchIndex = function(name)
      r.scans = r.scans + 1
      if name == "Rud-" then return 1 end
      if name == "Ail+" then return 2 end
    end,
    getSwitchValue = function() return r.pressed end,
    getFieldInfo = noop, getValue = noop,
    setStatusLedOverride = function() r.led = r.led + 1 end,
    lcd = {
      clear = function() r.screen = {} end,
      drawText = function(_, _, text) r.screen[text] = true end,
      drawRectangle = noop, drawFilledRectangle = noop,
    },
  }, { __index = _G })
  if native then env.getK1EstopState = function() return r.stop end end
  local api = assert(loadfile(script, "t", env))()
  function r:frame(t, held, active)
    self.now, self.pressed, self.stop = t, held, active
    api.background()
    assert(api.run(0) == 0)
  end
  return r
end

for _, saved in ipairs({100, -100, 0}) do
  local r = radio(saved, true)
  for _, frame in ipairs({
      {0, false, false}, {10, true, false}, {60, true, true},
      {500, true, true}, {510, false, true}, {550, true, true},
      {850, true, false}, {900, false, false}}) do
    r:frame(table.unpack(frame))
    -- The firmware composites the stop overlay *after* Lua returns.
    assert(r.screen["UPLINK"] and not r.screen["E-STOP"], "stale/duplicate Lua overlay")
    assert(r.reads == 0 and r.writes == 0 and r.gv2 == saved, "Lua touched GV2")
    assert(r.scans == 0, "Lua reinterpreted trims")
  end
  assert(r.led > 0)
end

-- Firmware without the capability must retain the old model-based path.
local legacy = radio(100, false)
legacy:frame(0, false)
assert(legacy.screen["ACTIVATED"])
legacy:frame(1, true)
legacy:frame(300, true)
assert(legacy.gv2 == 100)
legacy:frame(301, true)
assert(legacy.gv2 == -100 and legacy.writes == 1)
legacy:frame(302, false)
legacy:frame(303, true)
legacy:frame(353, true)
assert(legacy.gv2 == 100 and legacy.writes == 2)
print("PASS native firmware ownership, stale GV2, status/LED, legacy hold and release")
