-- Estilo Pro Tools (Shift+R): arma las pistas seleccionadas; si ya están todas armadas, las desarma.
local n = reaper.CountSelectedTracks(0)
if n == 0 then return reaper.defer(function() end) end
local armar = 0
for i = 0, n - 1 do
  if reaper.GetMediaTrackInfo_Value(reaper.GetSelectedTrack(0, i), "I_RECARM") == 0 then armar = 1 break end
end
reaper.Undo_BeginBlock()
for i = 0, n - 1 do
  reaper.SetMediaTrackInfo_Value(reaper.GetSelectedTrack(0, i), "I_RECARM", armar)
end
reaper.Undo_EndBlock("Armar pistas seleccionadas", -1)
