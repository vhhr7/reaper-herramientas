-- Estilo Pro Tools (Ctrl+Tab; en Mac, Cmd+Option+Tab): activa o apaga «Tab a transitorios».
-- El ajuste se conserva al cerrar REAPER. Puede ponerse como botón en una barra de herramientas.
local r = reaper
local activo = r.GetExtState("datawava_pt", "tab_transitorios") == "0"
r.SetExtState("datawava_pt", "tab_transitorios", activo and "1" or "0", true)
local _, _, seccion, comando = r.get_action_context()
r.SetToggleCommandState(seccion, comando, activo and 1 or 0)
r.RefreshToolbar2(seccion, comando)
local x, y = r.GetMousePosition()
r.TrackCtl_SetToolTip(activo and "Tab: transitorios" or "Tab: bordes de clip", x + 16, y + 16, true)
local hasta = r.time_precise() + 1.5
local function esperar()
  if r.time_precise() < hasta then r.defer(esperar) else r.TrackCtl_SetToolTip("", 0, 0, true) end
end
esperar()
