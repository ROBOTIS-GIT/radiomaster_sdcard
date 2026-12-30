-- Run from the package root: texlua tests/mode-table.lua [/mnt]
local nativeIO = io
local roots = { "sdcard" }
if arg and arg[1] then roots[#roots + 1] = arg[1] end
local checks = 0

local function read(path)
  local file = assert(nativeIO.open(path, "r"))
  local text = file:read("*a")
  file:close()
  return text
end

local function rows(count)
  local result = {}
  for i = 1, count do
    result[i] = string.format("Test_%015d,1000,-100", i)
  end
  return table.concat(result, "\n")
end

for _, root in ipairs(roots) do
  local tableText = read(root .. "/RADIO/k1-modes.txt")
  for _, script in ipairs({ "TELEMETRY/ROBOT.lua", "TOOLS/MODE.lua" }) do
    local path = root .. "/SCRIPTS/" .. script
    local source = read(path)
    assert(load(source, "@" .. path)) -- Compile the whole script, not just the loader.
    local numeric = script == "TELEMETRY/ROBOT.lua"
    local function check(content, expected, firstName)
      local position, closed, reads = 1, false, 0
      local mock = {
        open = function() if content ~= nil then return {} end end,
        read = function(_, size)
          reads = reads + 1
          assert(size == (reads == 1 and 8192 or 1))
          local chunk = content:sub(position, position + size - 1)
          position = position + #chunk
          return chunk
        end,
        close = function() closed = true end,
      }
      local env = setmetatable({ io = mock, model = {
        getGlobalVariable = function() return -100 end,
        setGlobalVariable = function() end,
      } }, { __index = _G })
      local modes
      if numeric then
        local prefix = assert(source:match("^(.-)\nlocal selected = 1"))
        modes = assert(load(prefix .. "\nreturn modes", path, "t", env))()
      else
        local api = assert(load(source, path, "t", env))()
        api.init()
        local seen = {}
        local function scan(fn)
          if seen[fn] then return end
          seen[fn] = true
          for i = 1, 40 do
            local name, value = debug.getupvalue(fn, i)
            if not name then break end
            if name == "modes" then modes = value end
            if type(value) == "function" then scan(value) end
          end
        end
        scan(api.init)
        scan(api.run)
      end
      assert(modes)
      assert(#modes == expected, path .. ": count")
      if not numeric then assert(modes[1].name == firstName, path .. ": fallback/load") end
      for i, mode in ipairs(modes) do
        if numeric then
          assert(type(mode) == "number" and mode == -100 + i - 1)
        else
          assert(mode.pwm == 1000 + 5 * (i - 1))
          assert(mode.pct == -100 + (i - 1))
        end
      end
      if content ~= nil then assert(closed and reads == 2) end
      checks = checks + 1
    end
    local fallback = "GetUp"
    if root == "sdcard" then
      -- The names follow mimic_selector 200 to 205 of the robot (ai_sapiens k1_config.yaml).
      local names = {}
      for name in tableText:gmatch("([^,\n]+),%d+,%-?%d+\n") do names[#names + 1] = name end
      assert(table.concat(names, ",", 1, 6) == "GetUp,LieFaceDown,LieFaceUp,Squat,Dance1,Dance2",
             "names of the first six slots")
      local builtin = assert(source:match('local defaultModeTable = "(.-)"')):gsub("\\n", "\n")
      assert(builtin == tableText:gsub("#[^\n]*\n", ""), path .. ": built-in table differs")
    end
    check(nil, 200, fallback)
    check("", 200, fallback)
    check(tableText, 200, fallback)
    for _, count in ipairs({ 10, 100, 200 }) do
      check(rows(count), count, "Test_000000000000001")
    end
    check(rows(9), 200, fallback)
    check(rows(201), 200, fallback)
    check(rows(200) .. "\nbroken", 200, fallback)
    check(rows(200) .. "\nBad,999,-100", 200, fallback)
    check(rows(200) .. "\nBad,1000,101", 200, fallback)
    local exact = rows(200) .. "\n#"
    exact = exact .. string.rep("x", 8192 - #exact)
    check(exact, 200, "Test_000000000000001")
    check(exact .. "x", 200, fallback)
    check(rows(200):gsub("\n", "\r\n"), 200, "Test_000000000000001")
    print("PASS " .. path)
  end
end
print(string.format("PASS %d loader cases", checks))
