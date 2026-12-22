-- toolName = TNS|Robot Mode|TNE

local GV_INDEX = 0   -- GV1
local FM_INDEX = 0   -- Flight Mode 0

local defaultModeTable = "Mimic_squat,1000,-100\nMimic_dance1,1005,-99\nMimic_dance2,1010,-98\nMimic_custom1,1015,-97\nMimic_custom2,1020,-96\nMimic_custom3,1025,-95\nMimic_custom4,1030,-94\nMimic_custom5,1035,-93\nMimic_custom6,1040,-92\nMimic_custom7,1045,-91\nMimic_custom8,1050,-90\nMimic_custom9,1055,-89\nMimic_custom10,1060,-88\nMimic_custom11,1065,-87\nMimic_custom12,1070,-86\nMimic_custom13,1075,-85\nMimic_custom14,1080,-84\nMimic_custom15,1085,-83\nMimic_custom16,1090,-82\nMimic_custom17,1095,-81\nMimic_custom18,1100,-80\nMimic_custom19,1105,-79\nMimic_custom20,1110,-78\nMimic_custom21,1115,-77\nMimic_custom22,1120,-76\nMimic_custom23,1125,-75\nMimic_custom24,1130,-74\nMimic_custom25,1135,-73\nMimic_custom26,1140,-72\nMimic_custom27,1145,-71\nMimic_custom28,1150,-70\nMimic_custom29,1155,-69\nMimic_custom30,1160,-68\nMimic_custom31,1165,-67\nMimic_custom32,1170,-66\nMimic_custom33,1175,-65\nMimic_custom34,1180,-64\nMimic_custom35,1185,-63\nMimic_custom36,1190,-62\nMimic_custom37,1195,-61\nMimic_custom38,1200,-60\nMimic_custom39,1205,-59\nMimic_custom40,1210,-58\nMimic_custom41,1215,-57\nMimic_custom42,1220,-56\nMimic_custom43,1225,-55\nMimic_custom44,1230,-54\nMimic_custom45,1235,-53\nMimic_custom46,1240,-52\nMimic_custom47,1245,-51\nMimic_custom48,1250,-50\nMimic_custom49,1255,-49\nMimic_custom50,1260,-48\nMimic_custom51,1265,-47\nMimic_custom52,1270,-46\nMimic_custom53,1275,-45\nMimic_custom54,1280,-44\nMimic_custom55,1285,-43\nMimic_custom56,1290,-42\nMimic_custom57,1295,-41\nMimic_custom58,1300,-40\nMimic_custom59,1305,-39\nMimic_custom60,1310,-38\nMimic_custom61,1315,-37\nMimic_custom62,1320,-36\nMimic_custom63,1325,-35\nMimic_custom64,1330,-34\nMimic_custom65,1335,-33\nMimic_custom66,1340,-32\nMimic_custom67,1345,-31\nMimic_custom68,1350,-30\nMimic_custom69,1355,-29\nMimic_custom70,1360,-28\nMimic_custom71,1365,-27\nMimic_custom72,1370,-26\nMimic_custom73,1375,-25\nMimic_custom74,1380,-24\nMimic_custom75,1385,-23\nMimic_custom76,1390,-22\nMimic_custom77,1395,-21\nMimic_custom78,1400,-20\nMimic_custom79,1405,-19\nMimic_custom80,1410,-18\nMimic_custom81,1415,-17\nMimic_custom82,1420,-16\nMimic_custom83,1425,-15\nMimic_custom84,1430,-14\nMimic_custom85,1435,-13\nMimic_custom86,1440,-12\nMimic_custom87,1445,-11\nMimic_custom88,1450,-10\nMimic_custom89,1455,-9\nMimic_custom90,1460,-8\nMimic_custom91,1465,-7\nMimic_custom92,1470,-6\nMimic_custom93,1475,-5\nMimic_custom94,1480,-4\nMimic_custom95,1485,-3\nMimic_custom96,1490,-2\nMimic_custom97,1495,-1\nMimic_custom98,1500,0\nMimic_custom99,1505,1\nMimic_custom100,1510,2\nMimic_custom101,1515,3\nMimic_custom102,1520,4\nMimic_custom103,1525,5\nMimic_custom104,1530,6\nMimic_custom105,1535,7\nMimic_custom106,1540,8\nMimic_custom107,1545,9\nMimic_custom108,1550,10\nMimic_custom109,1555,11\nMimic_custom110,1560,12\nMimic_custom111,1565,13\nMimic_custom112,1570,14\nMimic_custom113,1575,15\nMimic_custom114,1580,16\nMimic_custom115,1585,17\nMimic_custom116,1590,18\nMimic_custom117,1595,19\nMimic_custom118,1600,20\nMimic_custom119,1605,21\nMimic_custom120,1610,22\nMimic_custom121,1615,23\nMimic_custom122,1620,24\nMimic_custom123,1625,25\nMimic_custom124,1630,26\nMimic_custom125,1635,27\nMimic_custom126,1640,28\nMimic_custom127,1645,29\nMimic_custom128,1650,30\nMimic_custom129,1655,31\nMimic_custom130,1660,32\nMimic_custom131,1665,33\nMimic_custom132,1670,34\nMimic_custom133,1675,35\nMimic_custom134,1680,36\nMimic_custom135,1685,37\nMimic_custom136,1690,38\nMimic_custom137,1695,39\nMimic_custom138,1700,40\nMimic_custom139,1705,41\nMimic_custom140,1710,42\nMimic_custom141,1715,43\nMimic_custom142,1720,44\nMimic_custom143,1725,45\nMimic_custom144,1730,46\nMimic_custom145,1735,47\nMimic_custom146,1740,48\nMimic_custom147,1745,49\nMimic_custom148,1750,50\nMimic_custom149,1755,51\nMimic_custom150,1760,52\nMimic_custom151,1765,53\nMimic_custom152,1770,54\nMimic_custom153,1775,55\nMimic_custom154,1780,56\nMimic_custom155,1785,57\nMimic_custom156,1790,58\nMimic_custom157,1795,59\nMimic_custom158,1800,60\nMimic_custom159,1805,61\nMimic_custom160,1810,62\nMimic_custom161,1815,63\nMimic_custom162,1820,64\nMimic_custom163,1825,65\nMimic_custom164,1830,66\nMimic_custom165,1835,67\nMimic_custom166,1840,68\nMimic_custom167,1845,69\nMimic_custom168,1850,70\nMimic_custom169,1855,71\nMimic_custom170,1860,72\nMimic_custom171,1865,73\nMimic_custom172,1870,74\nMimic_custom173,1875,75\nMimic_custom174,1880,76\nMimic_custom175,1885,77\nMimic_custom176,1890,78\nMimic_custom177,1895,79\nMimic_custom178,1900,80\nMimic_custom179,1905,81\nMimic_custom180,1910,82\nMimic_custom181,1915,83\nMimic_custom182,1920,84\nMimic_custom183,1925,85\nMimic_custom184,1930,86\nMimic_custom185,1935,87\nMimic_custom186,1940,88\nMimic_custom187,1945,89\nMimic_custom188,1950,90\nMimic_custom189,1955,91\nMimic_custom190,1960,92\nMimic_custom191,1965,93\nMimic_custom192,1970,94\nMimic_custom193,1975,95\nMimic_custom194,1980,96\nMimic_custom195,1985,97\nMimic_custom196,1990,98\nMimic_custom197,1995,99\n"
local modes = {}

local function loadModeTable()
  local file = io.open("/RADIO/k1-modes.txt", "r")
  if file == nil then return end

  local content = io.read(file, 8192)
  local overflow = io.read(file, 1)
  io.close(file)
  if overflow ~= nil and #overflow > 0 then return end
  if content == nil or #content == 0 then return end

  local loaded = {}
  for line in string.gmatch(content, "[^\r\n]+") do
    local name, pwmText, pctText = string.match(
      line,
      "^%s*([^#][^,]-)%s*,%s*(%-?%d+)%s*,%s*(%-?%d+)%s*$"
    )
    local pwm = tonumber(pwmText)
    local pct = tonumber(pctText)
    if name ~= nil and #name > 0 and pwm ~= nil and pct ~= nil
       and pwm >= 1000 and pwm <= 2000 and pct >= -100 and pct <= 100 then
      if #loaded >= 200 then return end
      loaded[#loaded + 1] = { name = name, pwm = pwm, pct = pct }
    elseif string.match(line, "^%s*$") == nil
       and string.match(line, "^%s*#") == nil then
      loaded = {}
      break
    end
  end

  if #loaded >= 10 and #loaded <= 200 then
    for index = 1, #loaded do
      loaded[index].pwm = 1000 + (index - 1) * 5
      loaded[index].pct = -100 + (index - 1)
    end
    modes = loaded
  end
end

local selected = 1

local function nearestModeFromGv(value)
  local best = 1
  local bestDiff = math.abs(value - modes[1].pct)

  for i = 2, #modes do
    local diff = math.abs(value - modes[i].pct)
    if diff < bestDiff then
      best = i
      bestDiff = diff
    end
  end

  return best
end

local function applyMode()
  model.setGlobalVariable(GV_INDEX, FM_INDEX, modes[selected].pct)
end

local function syncFromCh11()
  local gv = model.getGlobalVariable(GV_INDEX, FM_INDEX)

  if gv ~= nil then
    selected = nearestModeFromGv(gv)
  end
end

local function changeMode(delta)
  selected = ((selected - 1 + delta) % #modes) + 1
  applyMode()
end

local function scrollStep()
  local speed = getRotEncSpeed and getRotEncSpeed() or 1
  if speed >= 20 then return 4 end
  if speed >= 5 then return 2 end
  return 1
end

local function init()
  loadModeTable()
if #modes == 0 then
  for name, pwm, pct in string.gmatch(defaultModeTable, "([^,\n]+),(%d+),(%-?%d+)") do
    modes[#modes + 1] = {name=name, pwm=tonumber(pwm), pct=tonumber(pct)}
  end
end
defaultModeTable = nil
  local gv = model.getGlobalVariable(GV_INDEX, FM_INDEX)

  if gv == nil then
    gv = -100
  end

  selected = nearestModeFromGv(gv)
  applyMode()
end

local function drawScreen()
  syncFromCh11()

  local m = modes[selected]
  local maxMode = #modes - 1

  lcd.clear()

  -- For the small 128x64 display
  if LCD_H <= 64 then
    lcd.drawText(0, 0, "Robot Mode CH11", SMLSIZE)

    lcd.drawText(0, 12, "Mode:", SMLSIZE)
    lcd.drawText(42, 12, string.format("%02d/%02d", selected - 1, maxMode), SMLSIZE)

    lcd.drawText(0, 24, "PWM:", SMLSIZE)
    lcd.drawText(42, 24, string.format("%d", m.pwm), SMLSIZE)
    lcd.drawText(80, 24, "us", SMLSIZE)

    lcd.drawText(0, 36, m.name, SMLSIZE)

    lcd.drawText(0, 50, string.format("G1:%+d Roll=Sel", m.pct), SMLSIZE)

  -- For larger displays
  else
    lcd.drawText(4, 4, "Robot Mode -> CH11", MIDSIZE)

    lcd.drawText(4, 30, "Mode", 0)
    lcd.drawText(80, 26, string.format("%02d / %02d", selected - 1, maxMode), DBLSIZE)

    lcd.drawText(4, 60, "PWM", 0)
    lcd.drawText(80, 58, string.format("%dus", m.pwm), MIDSIZE)

    lcd.drawText(4, 84, "Name", 0)
    lcd.drawText(80, 82, m.name, MIDSIZE)

    lcd.drawText(4, 108, "G1", 0)
    lcd.drawText(80, 106, string.format("%+d", m.pct), MIDSIZE)

    lcd.drawText(4, 136, "Rotate wheel: select", SMLSIZE)
    lcd.drawText(4, 150, "EXIT: close", SMLSIZE)
  end
end

local function run(event)
  if event == EVT_ROT_RIGHT
     or event == EVT_PLUS_FIRST
     or event == EVT_PLUS_BREAK
     or event == EVT_VIRTUAL_INC
     or event == EVT_VIRTUAL_NEXT then

    changeMode(scrollStep())

  elseif event == EVT_ROT_LEFT
     or event == EVT_MINUS_FIRST
     or event == EVT_MINUS_BREAK
     or event == EVT_VIRTUAL_DEC
     or event == EVT_VIRTUAL_PREVIOUS then

    changeMode(-scrollStep())

  elseif event == EVT_EXIT_BREAK
     or event == EVT_VIRTUAL_EXIT then

    return 1
  end

  drawScreen()
  return 0
end

return {
  init = init,
  run = run
}
