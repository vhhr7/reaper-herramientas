-- Estilo Pro Tools (Ctrl+C): copia los clips enteros y deja el cursor en su inicio y su primera pista seleccionada.
-- Así, al bajar de pista con ; y pegar, quedan exactamente en el mismo lugar.
local r = reaper
local inicio, pista
local primera, ultima, origen, pistas = math.huge, 0, {}, 0 -- pistas de origen, para pegar en otras
for i = 0, r.CountSelectedMediaItems(0) - 1 do
  local clip = r.GetSelectedMediaItem(0, i)
  local pos, t = r.GetMediaItemInfo_Value(clip, "D_POSITION"), r.GetMediaItem_Track(clip)
  local n = r.GetMediaTrackInfo_Value(t, "IP_TRACKNUMBER")
  primera, ultima = math.min(primera, n), math.max(ultima, n)
  if not origen[n] then origen[n] = true pistas = pistas + 1 end
  if not inicio or pos < inicio then inicio = pos end
  if not pista or n < r.GetMediaTrackInfo_Value(pista, "IP_TRACKNUMBER") then pista = t end
end
local razor = false
for i = 0, r.CountTracks(0) - 1 do
  local _, s = r.GetSetMediaTrackInfo_String(r.GetTrack(0, i), "P_RAZOREDITS", "", false)
  if s ~= "" then razor = true break end
end
local clips = r.GetCursorContext() == 1 and inicio and not razor
r.Main_OnCommand(40057, 0) -- Copy items/tracks/envelope points ignoring time selection
r.SetExtState("datawava_pt", "copia", clips and string.format("%d %d", pistas, ultima - primera + 1) or "", false)
if clips then
  r.SetEditCurPos(inicio, false, false)
  r.SetOnlyTrackSelected(pista)
  r.Main_OnCommand(40914, 0) -- Set first selected track as last touched track
  r.SetCursorContext(1)
end
r.defer(function() end) -- sin punto de deshacer propio
