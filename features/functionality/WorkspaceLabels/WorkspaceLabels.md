The `WorkspaceLabels` functionality, if enabled, will allow for the workspace icon on the bar to be
accompanied with a label indicating the primary client window on that workspace.

The workspace label is based on the label of the first tiled window (i.e. the master window) and
if there are no tiled windows then the label of the last focused floating window is used.

**WorkspaceLabels off**

![WorkspaceLabels_off.jpg](features/functionality/WorkspaceLabels/WorkspaceLabels_off.jpg)

**WorkspaceLabels on**

![WorkspaceLabels_on.jpg](features/functionality/WorkspaceLabels/WorkspaceLabels_on.jpg)

The client label is by default based on the window class, but this can be specified via client
[rules](Client_Rules) by including the .label option.

---

#### Configuration

```c
/* The below are only used if the WorkspaceLabels functionality is enabled */
static char *occupied_workspace_label_format = "%s: %s"; /* format of a workspace label */
static char *vacant_workspace_label_format = "%s";       /* format of an empty / vacant workspace */
static int lowercase_workspace_labels = 1;               /* whether to change workspace labels to lower case */
```

The `occupied_workspace_label_format` and `vacant_workspace_label_format` options are used depending
on whether there are clients labels to show or not.

For example if desired one could wrap the entire workspace text in square brackets, e.g.
`"[%s: %s]"` and `"[%s]"`.

When the workspace is empty (vacant) then the `%s` placeholder is replaced with the normal
workspace icon.

When the workspace is occupied then the first `%s` placeholder is replaced with the normal
workspace icon and the second `%s` placeholder is replaced with the client label.

The `lowercase_workspace_labels` setting will result in the client label to be changed to lower
case. If disabled then the label may come through in title case.

The label format supports [status2d](status2d) markup.

---

Back to [Functionality](Functionality).
