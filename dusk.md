Work in progress

<!---

Dependencies
   - libxcb
   - Xlib-libxcb
   - xcb-res


Concepts:
   - Clients
   - Workspaces
   - Layouts
   - Monitors
   - Tiled
   - Floating
      - move
      - resize
      - savefloats (feature)
   - fullscreen
   - scratchpads
   - WM
   - Bar


Additional info:
   - compositors, transparency
   - tools to take screenshots
   - how to install


A floating window belongs to the workspace
A non-floating window is managed by the layout
If there is no layout (NULL) then all windows are floating and managed by the workspace

X Window is what you see, a Client is used to represent that window

-->