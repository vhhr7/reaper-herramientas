-- Estilo Pro Tools (Ctrl+V): pega y devuelve el cursor al inicio de lo pegado, para repetir en otra pista.
-- Con varias pistas seleccionadas, los clips van en orden a esas pistas aunque vinieran de pistas separadas.
-- Con una sola, conservan la separación que tenían.
local r = reaper
local inicio = r.GetCursorPosition()
local PEGAR = 42398 -- Paste items/tracks

local destino, numero = {}, {}
for i = 1, r.CountSelectedTracks(0) do
  destino[i] = r.GetSelectedTrack(0, i - 1)
  numero[i] = r.GetMediaTrackInfo_Value(destino[i], "IP_TRACKNUMBER")
end
-- «PT copiar» y «PT cortar» anotan cuántas pistas tenían clips y cuántas abarcaban.
local origen, alto = r.GetExtState("datawava_pt", "copia"):match("^(%d+) (%d+)$")
origen, alto = tonumber(origen) or 0, tonumber(alto) or 0

local function seleccionar(pistas)
  r.SetOnlyTrackSelected(pistas[1])
  for i = 2, #pistas do r.SetTrackSelected(pistas[i], true) end
end

local function normal()
  if #destino > 1 then r.Main_OnCommand(40914, 0) end -- Set first selected track as last touched track
  local clips, pistas = r.CountMediaItems(0), r.CountTracks(0)
  r.Undo_BeginBlock()
  r.Main_OnCommand(PEGAR, 0)
  if r.CountMediaItems(0) > clips and r.CountTracks(0) == pistas then
    r.SetEditCurPos(inicio, false, false)
    r.SetCursorContext(1)
  end
  r.Undo_EndBlock("Pegar", -1)
end

-- Pega en pistas temporales al final, para no tocar los clips de otras pistas, y reparte desde ahí.
local function repartir()
  local base = r.CountTracks(0)
  r.Undo_BeginBlock()
  for i = 0, alto - 1 do r.InsertTrackAtIndex(base + i, false) end
  r.SetOnlyTrackSelected(r.GetTrack(0, base))
  r.Main_OnCommand(40914, 0)
  r.Main_OnCommand(PEGAR, 0)

  local grupos, bien = {}, r.CountTracks(0) == base + alto
  for i = base, r.CountTracks(0) - 1 do
    local pista, lista = r.GetTrack(0, i), {}
    for k = 0, r.CountTrackMediaItems(pista) - 1 do lista[#lista + 1] = r.GetTrackMediaItem(pista, k) end
    if #lista > 0 then grupos[#grupos + 1] = lista end
  end
  bien = bien and #grupos == origen
  if bien then
    for i, lista in ipairs(grupos) do
      for _, clip in ipairs(lista) do r.MoveMediaItemToTrack(clip, destino[i]) end
    end
    for i = base + alto - 1, base, -1 do r.DeleteTrack(r.GetTrack(0, i)) end
    seleccionar(destino)
    r.Main_OnCommand(40914, 0)
    r.SetEditCurPos(inicio, false, false)
    r.SetCursorContext(1)
  end
  r.Undo_EndBlock("Pegar", -1)
  if not bien then -- se copió otra cosa después, por ejemplo desde el menú: se deja todo como estaba
    r.Undo_DoUndo2(0)
    for i, n in ipairs(numero) do destino[i] = r.GetTrack(0, n - 1) end
    seleccionar(destino)
    r.SetEditCurPos(inicio, false, false)
  end
  return bien
end

r.PreventUIRefresh(1)
if not (origen > 1 and #destino >= origen and repartir()) then normal() end
r.PreventUIRefresh(-1)
r.TrackList_AdjustWindows(false)
r.UpdateArrange()
