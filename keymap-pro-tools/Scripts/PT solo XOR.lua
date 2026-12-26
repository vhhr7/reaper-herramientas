-- Estilo Pro Tools (Shift+S): solo X-OR. Pone en solo las pistas seleccionadas y cancela el solo de las demás.
-- Si las seleccionadas ya son las únicas en solo, lo quita.
if reaper.CountSelectedTracks(0) == 0 then return reaper.defer(function() end) end
local iguales = true
for i = 0, reaper.CountTracks(0) - 1 do
  local pista = reaper.GetTrack(0, i)
  local solo = reaper.GetMediaTrackInfo_Value(pista, "I_SOLO") ~= 0
  if solo ~= reaper.IsTrackSelected(pista) then iguales = false break end
end
reaper.Undo_BeginBlock()
reaper.PreventUIRefresh(1)
reaper.Main_OnCommand(40340, 0) -- Unsolo all tracks
if not iguales then reaper.Main_OnCommand(40728, 0) end -- Solo tracks
reaper.PreventUIRefresh(-1)
reaper.Undo_EndBlock("Solo X-OR", -1)
