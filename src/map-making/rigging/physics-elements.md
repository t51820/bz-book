# Physics elements

If your map has moving elements, you'll want to make sure the physics is run by the server only.
Rig your moving elements into a Model with the PrimaryPart set, then give the PrimaryPart the tag `PhysicsProp`

<!-- more -->

## What is Network Ownership?

In Roblox, every physics assembly has a *network owner*. This network owner can either be the server or any one of the players connected to the server.

In a normal Roblox game, players who touch physics assemblies will usually handle the physics for them locally and replicate those changes to other clients. This has its benefits, but in Blast Zone, we prefer everything to be processed by the server. That means we have to override the automatic *physics ownership* of a model to always be owned by the server.

See Roblox's official documentation on [Network ownership](https://create.roblox.com/docs/physics/network-ownership)

## Rigging your Model

If you have a model that is unanchored and you want to set its physics ownership to the server, simply add the `PhysicsProp` tag to the PrimaryPart of your model.

## PhysicsProp Tag

Note that the `PhysicsProp` tag only works on BaseParts, so you cannot put it on the model itself. You have to put it on a part. Also note that you can put the `PhysicsProp` tag on any part, but you should only put it on props or debris.

## When Not To Use PhysicsProp

Do not use the PhysicsProp tag on tools, characters, or on anchored parts.
