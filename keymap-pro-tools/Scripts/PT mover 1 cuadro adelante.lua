-- Estilo Pro Tools (, . y M /): mueve los clips seleccionados o, si no hay, el cursor.
-- Usa los cuadros por segundo del proyecto. Los cuatro «PT mover…» son el mismo código:
-- la cantidad y la dirección salen del nombre del archivo.
local r = reaper
local _, archivo = r.get_action_context()
local cuadros = tonumber(archivo:match("PT mover (%d+) cuadro")) or 1
local atras = archivo:find("atras", 1, true) ~= nil
local CUADROS, POSICION, CURSOR = 18, 0, 6 -- unidades y destino de ApplyNudge
if r.CountSelectedMediaItems(0) > 0 then
  r.Undo_BeginBlock()
  r.ApplyNudge(0, 0, POSICION, CUADROS, cuadros, atras, 0)
  r.Undo_EndBlock("Mover clips " .. cuadros .. (cuadros == 1 and " cuadro" or " cuadros"), -1)
else
  r.ApplyNudge(0, 0, CURSOR, CUADROS, cuadros, atras, 0)
  r.defer(function() end) -- sin punto de deshacer
end
