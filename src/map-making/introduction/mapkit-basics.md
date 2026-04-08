# The basics of MapKit

Most attributes you will want to edit are on the MapCollection instance. 
To configure teams, you will set Attributes on Team instances within the Teams configuration.
<!-- more -->

You can find general map settings on the "MapCollection" folder:

- `CanTeamkill`: Is teamkilling enabled in TDM?
- `Duration`: The duration of the map in seconds
- `GameMode`: FFA or TDM
- `Lighting`: See [List of Lighting Presets](/chapter1/page6/)
- `Name`: Name of the map to display
- `Picture`: A roblox image id to use for the map (should be square, ideally 1024x1024)
- `StartingTeam`: The name of the team that players should start on (if any)

If you'd like to use custom props with your map, you can include them in the "CustomProps" folder.
They will be moved into ReplicatedStorage and can be spawned in like any other prop.
Props that have the same name as default props will not be imported.

NOTE: Teams configuration are only used if the GameMode is a teams-enabled gamemode (TDM is the only one currently)
NOTE: The model must be public for Blast Zone to import it! Private models cannot be loaded in-game.
