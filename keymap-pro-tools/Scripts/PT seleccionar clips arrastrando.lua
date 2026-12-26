-- Estilo Pro Tools (opcional, sin tecla): arrastrar con el botón izquierdo en un espacio vacío de la pista
-- selecciona los clips y el tiempo. Al ejecutarlo otra vez vuelve al ajuste de fábrica de REAPER.
local r = reaper
local CONTEXTO, SIN_TECLAS, CLIPS_Y_TIEMPO = "MM_CTX_TRACK", 0, "10 m" -- Marquee select items and time
local activar = r.GetMouseModifier(CONTEXTO, SIN_TECLAS) ~= CLIPS_Y_TIEMPO
r.SetMouseModifier(CONTEXTO, SIN_TECLAS, activar and CLIPS_Y_TIEMPO or -1)
r.MB(activar and "Activado: arrastra desde un espacio vacío para seleccionar clips.\n\nOn: drag from an empty area to select items."
  or "Apagado: arrastrar vuelve a seleccionar solo tiempo.\n\nOff: dragging selects time only again.", "Estilo Pro Tools", 0)
r.defer(function() end)
