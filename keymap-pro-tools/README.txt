PRO TOOLS-STYLE SHORTCUTS FOR REAPER 1.2
https://datawava.com/en/tools/reaper-shortcuts/

INSTALL
1. In REAPER, press ? and export your current shortcuts from the Key map menu.
2. Open Options > Show REAPER resource path.
3. Copy the KeyMaps and Scripts folders from this ZIP there. If your system
   asks, merge them with the existing folders; do not replace them.
4. Press ? again, open the Key map menu, choose import and select
   "Estilo Pro Tools.ReaperKeyMap".
5. Optional, to select items by dragging with the left button: in the action
   list, find "PT seleccionar clips arrastrando" and run it once. Run it
   again to turn it off.

On Mac, Ctrl is Cmd and Alt is Option.

EDIT ITEMS
B                  Separate at the time selection or at the cursor
A / S              Trim start / end to the cursor
D / G              Fade from the start / to the end
F                  Crossfade in the time selection
Ctrl+D             Duplicate
Ctrl+M / Ctrl+G    Mute / group
, / .              Move the selected items one frame back / forward or,
                   with none selected, the cursor
M / /              Same, six frames

COPY AND PASTE
Ctrl+C / X / V     Copy, cut and paste. Move down a track with ; and paste:
                   items land at the same position. With several destination
                   tracks selected, they fill them in order

MOVE AROUND
Tab / Shift+Tab    Next / previous transient or item edge
Ctrl+Tab           Turn Tab to Transients on or off
                   (Cmd+Option+Tab on Mac)
R / T              Zoom out / in horizontally
Wheel              Scroll the session vertically
Alt + wheel        Horizontal zoom
Enter              Go to start
Numpad Enter       Add a marker

TRACKS AND MIX
P / ;              Previous / next track
Shift+P / Shift+;  Add the track above / below to the selection
Shift+arrows       Same
Shift+S            X-OR solo: cancels the previous solo
Shift+M            Mute
Shift+R            Record arm
Shift+I            Cycle input monitoring
Ctrl+=             Show or hide the mixer

Frames follow the project: check them in File > Project Settings.

TO UNDO
Restore the factory shortcuts from the Key map menu or import your backup.

Tested with REAPER 7.86 on Linux; not on Mac or Windows yet.
MIT license. Pro Tools is a trademark of Avid Technology, Inc. and REAPER
belongs to Cockos Incorporated. Not affiliated with either company.
