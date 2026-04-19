# Introduction to rigging

In Blast Zone, everything is configured with tags and attributes.

You should have a basic understanding of [how tags work in Roblox](https://create.roblox.com/docs/studio/properties#instance-tags).
You should also know [how attributes work.](https://create.roblox.com/docs/en-us/scripting/attributes)

Blast Zone uses **tags** to apply special scripted behaviors to instances. It's important that you use the correct instances that each tag requires.
For example, the `Bob` tag makes parts bob up and down. It only works on `BasePart` instances, so `MeshPart`, `Part`, `WedgePart`, etc.

Most tags have **attributes** that let you tune an instance's behavior. It's important that you type the attribute name correctly and make sure it's of the right type. If you create a prop with the `Bomb` tag, the `ExplosionRadius` attribute has to be a number. If it's a string, it won't be processed correctly. Attributes are frequently used on map props, tools, and physics props.

In general, you can make whatever prop you're thinking of by copying an example from the models in MapKit.

It's also important to note that tags can be combined with each other. For example, destructible parts on maps often have the `Destructible` tag (so they can be destroyed), the `Interactable` tag (so they can be interacted with melee tools) and the `Explodable` tag (so that bombs will interact with them). There are also many special tags such as the `Unplaceable` which will forbid structures from being built on a certain part.

A full list of tags is available in the Tag Reference. To get an idea of how tags work, we recommend looking at these:

- Bomb
- Booster
- Portals
- Portal
- Bat
- PhysicsPart
- Unplaceable
- Destructible
- Interactable
- Explodable
- Gyro
- RollingFriction

Most tags are a derivative of these in some way.
