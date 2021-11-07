The `SchemeWsNorm` colour scheme may used by the
[Workspace Module](Workspace-Module#colours):

   - when the workspace is not visible

Technically the only thing referring to this colour scheme within the code base is the
[bar rules](Bar-Rules) configuration that sets this as the default colour scheme for the workspace
module.

```c
static const BarRule barrules[] = {
   /* monitor  bar    scheme   lpad rpad value  alignment               sizefunc                  drawfunc                 clickfunc                 hoverfunc                 name */
   { -1,       0,     4,       0,   5,   0,     BAR_ALIGN_LEFT,         size_workspaces,          draw_workspaces,         click_workspaces,         hover_workspaces,         "workspaces" },
                      ^-- 4 here referring to SchemeWsNorm
```

Back to [Xresources](Xresources).
