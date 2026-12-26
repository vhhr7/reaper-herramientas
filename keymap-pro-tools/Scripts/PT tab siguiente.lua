-- Estilo Pro Tools (Tab / Shift+Tab): recorre las pistas seleccionadas sin tener que seleccionar clips.
-- Con «Tab a transitorios» activo para en transitorios y bordes de clip; apagado, solo en los bordes.
-- «PT tab siguiente» y «PT tab anterior» son el mismo código: la dirección sale del nombre del archivo.
local r = reaper
local _, archivo = r.get_action_context()
local dir = archivo:find("anterior", 1, true) and -1 or 1
local transitorios = r.GetExtState("datawava_pt", "tab_transitorios") ~= "0"
local accion = dir == 1 and 40375 or 40376 -- Move cursor to next / previous transient in items
local MARGEN = 0.0005

local function fin() r.defer(function() end) end -- sin punto de deshacer
if r.CountSelectedTracks(0) == 0 then
  if transitorios then r.Main_OnCommand(accion, 0) end
  return fin()
end

local cursor, destino = r.GetCursorPosition(), nil
local function probar(p)
  if (p - cursor) * dir > MARGEN and (not destino or (destino - p) * dir > 0) then destino = p end
end

local dentro = {}
for i = 0, r.CountSelectedTracks(0) - 1 do
  local pista = r.GetSelectedTrack(0, i)
  for k = 0, r.CountTrackMediaItems(pista) - 1 do
    local clip = r.GetTrackMediaItem(pista, k)
    local a = r.GetMediaItemInfo_Value(clip, "D_POSITION")
    local b = a + r.GetMediaItemInfo_Value(clip, "D_LENGTH")
    probar(a) probar(b)
    -- Solo puede haber un transitorio antes del próximo borde si el cursor está dentro del clip.
    if cursor + dir * MARGEN > a and cursor + dir * MARGEN < b then dentro[#dentro + 1] = clip end
  end
end

r.PreventUIRefresh(1)
if transitorios and #dentro > 0 then
  local antes = {}
  for i = 0, r.CountSelectedMediaItems(0) - 1 do antes[#antes + 1] = r.GetSelectedMediaItem(0, i) end
  local function elegir(lista)
    for i = r.CountSelectedMediaItems(0) - 1, 0, -1 do r.SetMediaItemSelected(r.GetSelectedMediaItem(0, i), false) end
    for _, clip in ipairs(lista) do r.SetMediaItemSelected(clip, true) end
  end
  for _, clip in ipairs(dentro) do
    elegir({ clip })
    r.SetEditCurPos(cursor, false, false)
    r.Main_OnCommand(accion, 0)
    probar(r.GetCursorPosition())
  end
  elegir(antes)
end
r.SetEditCurPos(destino or cursor, true, false)
r.PreventUIRefresh(-1)
r.UpdateArrange()
fin()
