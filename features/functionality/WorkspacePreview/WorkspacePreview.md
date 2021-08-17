The `WorkspacePreview` functionality, if enabled, will allow for preview images be displayed when
hovering the mouse cursor over workspace icons in the bar for workspaces that are occupied by
clients.

![WorkspacePreview.gif](features/functionality/WorkspacePreview/WorkspacePreview.gif)

The placement of the preview is relative to the mouse cursor.

The preview window will have the class and instance hints of "preview" and "preview" for now.

**Known Issues**
* Workspace previews do not yet work properly with alpha transparency
* workspace preview images are captured as part of the next preview image when changing workspaces
* if viewing multiple workspaces then the entire view is stored as a preview

Also refer to the [Workspace](Workspace_Module) bar module.

Back to [Functionality](Functionality).
