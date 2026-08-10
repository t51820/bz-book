# Tool

A tag placed on all tools.

## Attributes

- `Enabled` - `boolean` Is this tool enabled? (Editable)
- `CooldownGroup` - `string` The cooldown group this tool is in. If empty, the tool does not share cooldowns. (Editable)
- `Owner` - `string` The owner of this tool. (Not editable)
- `Grip` - `CFrame` The grip this tool should automatically rig with. (Not editable)
- `ItemKey` - `string` If this tool was given by the server, indicates the item key in the inventory this tool corresponds to. (Not editable)
- `Active` - `boolean` A special attribute that dictates whether a tool is currently active and shouldn't be unequipped by secondary actions like sprinting. (Not editable)
- `UseSingleTap` - `boolean` On mobile, can this tool be equipped and activated in a single tap? (Not editable)
- `Team` - `string` The team this tool is associated with. (Not editable)
- `Equipped` - `boolean` Is this tool equipped? (Not editable)
- `Icon` - `string` The image this tool should display in hotbars. (Not editable)
- `Cooldown` - `number` The cooldown for this tool. (Editable)
