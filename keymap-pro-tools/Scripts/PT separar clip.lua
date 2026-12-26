-- Estilo Pro Tools (B): separa en la selección de tiempo; si no hay, en el cursor.
local a, b = reaper.GetSet_LoopTimeRange(false, false, 0, 0, false)
local razor = false
for i = 0, reaper.CountTracks(0) - 1 do
  local _, s = reaper.GetSetMediaTrackInfo_String(reaper.GetTrack(0, i), "P_RAZOREDITS", "", false)
  if s ~= "" then razor = true break end
end
if razor or b > a then
  reaper.Main_OnCommand(40061, 0) -- Split items at time selection or razor edit
else
  reaper.Main_OnCommand(40012, 0) -- Split items at edit or play cursor
end
