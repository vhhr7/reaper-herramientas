-- Estilo Pro Tools (Ctrl+V): pega y devuelve el cursor al inicio de lo pegado, para repetir en otra pista.
local r = reaper
local inicio, clips = r.GetCursorPosition(), r.CountMediaItems(0)
local pistas = r.CountTracks(0)
r.Undo_BeginBlock()
r.Main_OnCommand(42398, 0) -- Paste items/tracks
if r.CountMediaItems(0) > clips and r.CountTracks(0) == pistas then
  r.SetEditCurPos(inicio, false, false)
  r.SetCursorContext(1)
end
r.Undo_EndBlock("Pegar", -1)
