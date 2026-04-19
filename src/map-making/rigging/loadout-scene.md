# Loadout scene

The loadout scene is a special model in your map collection that is shown when the player is equipping items. This is usually themed alongside the map. You can find an example in MapKit. In general, this model must have its `PrimaryPart` set, as it's moved with `:PivotTo()` when it's loaded into the workspace. You must also have the rigging part `Character` placed where you want the character to be.
