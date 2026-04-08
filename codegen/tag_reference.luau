--!strict
-- Information about all game tags

-- All types of attributes
-- Referenced from https://create.roblox.com/docs/studio/instance-attributes
export type AttributeType = "string"
	| "boolean"
	| "number"
	| "UDim"
	| "UDim2"
	| "BrickColor"
	| "Color3"
	| "Vector2"
	| "Vector3"
	| "NumberSequence"
	| "ColorSequence"
	| "NumberRange"
	| "Rect"
	| "CFrame"

export type Attribute = {
	-- The description of this attribute.
	Description: string,
	-- The primitive type of this attribute.
	Type: AttributeType,
	-- Can this attribute be edited in sandbox mode?
	CanBeEdited: boolean,
	-- Can this attribute be nil?
	CanBeNil: boolean?,
}

export type Tag = {
	-- The description of this tag.
	Description: string,
	-- Notes about this tag.
	Notes: { string },
	-- Check to see if this works on a certain instance.
	-- Throws an error if it doesn't work on the aforementioned instance
	-- *** Always wrap in pcall or xpcall! ***
	WorksOn: (instance: Instance) -> (),
	-- Can this tag be added in sandbox mode?
	CanBeAdded: boolean,
	-- Attributes about this tag.
	Attributes: { [string]: Attribute }
}

export type Tags = {
	-- A dictionary of tags
	[string]: Tag
}

export type AttributeDefaults = {
	-- Default types for all attributes
	[AttributeType]: any
}

local Tags: Tags = {}

Tags.Workspace = {
	Description = "The workspace of the game. Contains many game globals.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance == workspace,
			"Workspace can only be placed on game:GetService(\"Workspace\")"
		)
	end,
	CanBeAdded = false,
	Attributes = {
		MapTimeLeft = {
			Description = "How much time is left on the map.",
			Type = "number",
			CanBeEdited = true,
		},
		GameMode = {
			Description = "The current gamemode the game is using.",
			Type = "string",
			CanBeEdited = true,
		},
		CharacterFlingMultiplier = {
			Description = "The default fling multiplier for all characters.",
			Type = "number",
			CanBeEdited = true,
		},
		CharacterMomentumBleed = {
			Description = "The default momentum bleed for all characters.",
			Type = "number",
			CanBeEdited = true,
		},
		CharacterWalkSpeed = {
			Description = "The default WalkSpeed for all characters.",
			Type = "number",
			CanBeEdited = true,
		},
		CharacterJumpPower = {
			Description = "The default JumpPower for all characters.",
			Type = "number",
			CanBeEdited = true,
		},
		CharacterBlastSpeed = {
			Description = "How much velocity is added to characters for every 1 explosion power.",
			Type = "number",
			CanBeEdited = true,
		},
		CharacterRespawnTime = {
			Description = "The respawn time for characters.",
			Type = "number",
			CanBeEdited = true,
		},
		PartBlastSpeed = {
			Description = "How much velocity is added to parts for every 1 explosion power.",
			Type = "number",
			CanBeEdited = true,
		},
		UseCooldowns = {
			Description = "Whether or not cooldowns are enabled.",
			Type = "boolean",
			CanBeEdited = true,
		},
		PassiveMode = {
			Description = "Is the game in passive mode? (Players can't damage other players)",
			Type = "boolean",
			CanBeEdited = true,
		},
		RigDebrisAsEffects = {
			Description = "Should the game rig debris as effects?",
			Type = "boolean",
			CanBeEdited = true,
		},
		DespawnDebris = {
			Description = "Should the game despawn debris?",
			Type = "boolean",
			CanBeEdited = true,
		},
		PrivateServerOwnerId = {
			Description = "The userId of whoever owns this private server, if any",
			Type = "number",
			CanBeEdited = false,
		},
		IsMapRotating = {
			Description = "Is the map currently rotating?",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true,
		},
		NeedsAutoBalance = {
			Description = "Does the game need an autobalance?",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true,
		}
	}
}

Tags.Teams = {
	Description = "A tag placed on Teams. Contains team information.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance == game:GetService("Teams"),
			"Teams can only be placed on game:GetService(\"Teams\")"
		)
	end,
	CanBeAdded = false,
	Attributes = {
		CanTeamkill = {
			Description = "If teams are enabled, can people teamkill?",
			Type = "boolean",
			CanBeEdited = true,
		},
		StartingTeam = {
			Description = "The starting team people should be on, if any.",
			Type = "string",
			CanBeEdited = true,
		}
	}
}

Tags.Brick = {
	Description = "A brick used to build a Wall.",
	Notes = {
		"Make it so that walls placed on this part have their position snapped."
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = false,
	Attributes = {

	}
}

Tags.Foilage = {
	Description = "A foilage effect.",
	Notes = {
		"Foilage rotates around the pivot and must be anchored.",
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
		assert(instance.Anchored == true,
			`{instance} must be anchored`
		)
	end,
	CanBeAdded = true,
	Attributes = {

	}
}

Tags.Hitbox = {
	Description = "An active hitbox.",
	Notes = {
		"A part in workspace."
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Duration = {
			Description = "The duration of this hitbox.",
			Type = "number",
			CanBeEdited = false,
		},
		HitParts = {
			Description = "Does this hitbox hit parts?",
			Type = "boolean",
			CanBeEdited = false,
		},
		HitCharacters = {
			Description = "Does this hitbox hit characters?",
			Type = "boolean",
			CanBeEdited = false,
		},
		HitCharacterLimbs = {
			Description = "Does this hitbox hit character limbs?",
			Type = "boolean",
			CanBeEdited = false,
		},
		UseAssemblies = {
			Description = "Does this hitbox use assembly cooldowns?",
			Type = "boolean",
			CanBeEdited = false,
		},
	}
}

Tags.Explodable = {
	Description = "This part can be queried by explosions.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = true,
	Attributes = {

	},
}

Tags.SpaseAlien = {
	Description = "A tag placed on SpaseAliens to make them move.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)
		assert(instance.PrimaryPart ~= nil,
			`{instance} cannot have PrimaryPart set to nil`
		)
		assert(instance.PrimaryPart:FindFirstChild("Forces"),
			`{instance.PrimaryPart} must have a child named Forces`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Speed = {
			Description = "The speed at which the spase alien moves.",
			Type = "number",
			CanBeEdited = true,
		},
		MoveDelay = {
			Description = "The period for spase alien movement.",
			Type = "number",
			CanBeEdited = true,
		},
		RegionLower = {
			Description = "The upper bound of the region this SpaseAlien can move in.",
			Type = "Vector3",
			CanBeEdited = true,
		},
		RegionUpper = {
			Description = "The lower bound of the region this SpaseAlien can move in.",
			Type = "Vector3",
			CanBeEdited = true,
		},
		FollowPlayers = {
			Description = "Whether or not this SpaseAlien follows players.",
			Type = "boolean",
			CanBeEdited = true,
		},
		FloatHeight = {
			Description = "The height above the ground at which this SpaseAlien floats.",
			Type = "number",
			CanBeEdited = true,
		}
	}
}

-- TODO: Fill in this Tags entry
Tags.UseParentOwner = {
	Description = "Use the parent for ownership.",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = false,
	Attributes = {

	},
}

-- TODO: Fill in this Tags entry
Tags.PlasmaBall = {
	Description = "A plasma ball effect.",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = false,
	Attributes = {

	},
}

-- TODO: Fill in this Tags entry
Tags.PlasmaBalls = {
	Description = "Two plasma balls.",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = false,
	Attributes = {
		DetonateBombs = {
			Description = "Whether or not the beam detonates bombs",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		}
	},
}

Tags.Anger = {
	Description = "When this part is exploded, it does something.",
	Notes = {
		"Part must have the \"Explodable\" tag to work."
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
		assert(instance:HasTag("Explodable"),
			`{instance} must have the Explodable tag`
		)
	end,
	CanBeAdded = true,
	Attributes = {
		SpawnProp = {
			Description = "The name of the prop to spawn, if any.",
			Type = "string",
			CanBeEdited = true,
		},
		Sound = {
			Description = "The name of the sound to play, if any.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		MustDestroy = {
			Description = "The name of the sound to play, if any.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		AngeredBy = {
			Description = "Who angered this obelisk? Set when angered.",
			Type = "string",
			CanBeEdited = true,
		},
		AngeredByTeam = {
			Description = "Which team angered this obelisk? Set when angered.",
			Type = "string",
			CanBeEdited = true,
		},
	},
}

Tags.NPC = {
	Description = "This tag is placed on the NPC prop.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)

	end,
	CanBeAdded = false,
	Attributes = {
		Tool = {
			Description = "The tool this NPC should be given, if any.",
			Type = "string",
			CanBeEdited = false,
		},
		Appearance = {
			Description = "The appearance to make this NPC.",
			Type = "number",
			CanBeEdited = true,
		},
		DisplayName = {
			Description = "The display name to give this NPC, if any.",
			Type = "string",
			CanBeEdited = true,
		},
		HideNameTag = {
			Description = "Should the name tag be hidden?",
			Type = "boolean",
			CanBeEdited = true,
		},
		Personality = {
			Description = "The personality of this NPC. Values are: Aggressive, Passive, StandStill, and Attack.",
			Type = "string",
			CanBeEdited = true,
		},
		DeathProp = {
			Description = "The prop to spawn on death, if any.",
			Type = "string",
			CanBeEdited = true,
		},
		WalkSpeed = {
			Description = "The WalkSpeed to use for this NPC.",
			Type = "number",
			CanBeEdited = true,
		},
	},
}

Tags.Emote = {
	Description = "A simple emote. Can be edited with attributes.",
	Notes = {
		"In Blast Zone, all emotes are basically just tools and should be treated as such.",
		"The only way emotes are differentiated from tools are that tools are given with GiveTool.",
		"To modify this emote, place certain instances inside the model.",
		"Parent an Animation named StartAnimation to set the start animation.",
		"Parent an Animation named LoopAnimation to set the loop animation.",
		"Parent an Animation named EndAnimation to set the end animation.",
		"To add sounds, place a part named Sounds inside the model.",
		"Sound instances named StartSound in Sounds will be played when the emote starts.",
		"Sound instances named EndSound in Sounds will be played when the emote ends.",
	},
	WorksOn = function(instance: Instance)
		assert(instance:HasTag("Tool"),
			`{instance} must have the Tool tag`
		)
	end,
	CanBeAdded = true,
	Attributes = {
		CanMove = {
			Description = "Can the player move while using this emote?",
			Type = "boolean",
			CanBeEdited = true,
		},
		WalkSpeedMultiplier = {
			Description = "The walkspeed multiplier this emote should use, if any.",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		StartSpeed = {
			Description = "The speed for the start of the animation.",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		LoopSpeed = {
			Description = "The speed for the loop of the animation.",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		EndSpeed = {
			Description = "The speed for the end of the animation.",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		SpawnProp = {
			Description = "The prop to spawn when a spawnprop signal is passed",
			Type = "string",
			CanBeEdited = false,
			CanBeNil = true,
		},
		SpawnPropOffset = {
			Description = "The offset of the prop to spawn it at (relative to torso)",
			Type = "CFrame",
			CanBeEdited = false,
			CanBeNil = true,
		},
		StyleBoost = {
			Description = "Does this emote give a bonus when used while momentum is enabled",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true,
		},
	},
}

Tags.Destructible = {
	Description = "This part can be broken by Explosions. Use with the Explodable tag.",
	Notes = {
		"When the part is in an explosion, Anchored will be set to false, CanCollide will be set to true, the Interactable tag will be added, the PhysicsProp tag will be added, the Explodable tag will be removed, and the part will be flung.",
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)

	end,
	CanBeAdded = true,
	Attributes = {

	},
}

Tags.RocketHammer = {
	Description = "Rocket hammer which takes on effects",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = false,
	Attributes = {
		RocketCount = {
			Description = "How many rockets are on this rocket hammer",
			Type = "number",
			CanBeEdited = false,
		}
	}
}

Tags.CanRideRail = {
	Description = "This part can ride a rail.",
	Notes = {
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
		assert(instance.Anchored == false,
			`{instance} cannot be anchored`
		)

	end,
	CanBeAdded = true,
	Attributes = {
		OnRail = {
			Description = "Is this part currently on a rail?",
			Type = "boolean",
			CanBeEdited = false
		},
	},
}

Tags.Factory = {
	Description = "Placed on a part to turn it into a factory.",
	Notes = {
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = true,
	Attributes = {
		FactoryProp = {
			Description = "The prop that the factory spawns.",
			Type = "string",
			CanBeEdited = true
		},
		FactoryInterval = {
			Description = "The amount of time between prop spawns.",
			Type = "number",
			CanBeEdited = true
		},
		FactoryDespawnTime = {
			Description = "The amount of time before factory props despawn.",
			Type = "number",
			CanBeEdited = true
		}
	},
}

Tags.Interactable = {
	Description = "Lets part be be pushed (if unanchored).",
	Notes = {
		"If the part is anchored, it will not receive flings and impulses.",
		"If the part is welded to an anchored part, it will not receive flings and impulses.",
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = true,
	Attributes = {
		PlayerFling = {
			Description = "If defined, changes the weight of player flings.",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ExplosionFling = {
			Description = "If defined, changes the weight of explosion flings.",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		MapFling = {
			Description = "If defined, changes the weight of map flings.",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
	}
}

Tags.PhysicsProp = {
	Description = "Removes physics ownership from part.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.RollingFriction = {
	Description = "When near or under walking speeds, the prop will slow down its roll.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		RollingFrictionDisabled = {
			Description = "Is the friction disabled?",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
	},
}

Tags.Gyro = {
	Description = "Adds a constraint that prevents tilting.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.AngularDampening = {
	Description = "Adds a constraint that slows angular velocity.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.LightningRod = {
	Description = "When the weather has lightning, there's a chance it'll strike here.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.Unplaceable = {
	Description = "Buildables cannot be placed on this part.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = true,
	Attributes = {

	},
}

Tags.Hitbox = {
	Description = "This part will parry FlingObjects.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = true,
	Attributes = {

	},
}

Tags.Character = {
	Description = "A tag placed on all characters.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)

		-- Make sure the HumanoidRootPart is correct
		local hrp = instance:FindFirstChild("HumanoidRootPart")
		assert(hrp ~= nil,
			`{instance} must have a child named HumanoidRootPart`
		)
		assert(hrp:IsA("BasePart"),
			`{hrp} must be a BasePart`
		)

		-- Make sure the Humanoid is correct
		local humanoid = instance:FindFirstChildOfClass("Humanoid")
		assert(humanoid ~= nil,
			`{instance} must have a child named Humanoid`

		)
		assert(humanoid:IsA("Humanoid"),
			`{humanoid} must be a Humanoid`
		)

		-- Make sure the Head is correct
		local head = instance:FindFirstChild("Head")
		assert(head ~= nil,
			`{instance} must have a child named Head`

		)
		assert(head:IsA("BasePart"),
			`{head} must be a BasePart`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Momentum = {
			Description = "Whether momentum is currently enabled.",
			Type = "boolean",
			CanBeEdited = false,
		},
		MomentumTime = {
			Description = "The amount of time that momentum has been enabled for.",
			Type = "boolean",
			CanBeEdited = false,
		},
		Flying = {
			Description = "Whether flying is currently enabled.",
			Type = "boolean",
			CanBeEdited = false,
		},
		OnRail = {
			Description = "Whether the character is currently on a rail.",
			Type = "boolean",
			CanBeEdited = false,
		},
		OverrideCharacterCollision = {
			Description = "Whether this character uses custom collision.",
			Type = "boolean",
			CanBeEdited = true,
		},
		Boss = {
			Description = "Is this a boss?",
			Type = "boolean",
			CanBeEdited = true,
		},
		Look = {
			Description = "The direction this character is looking.",
			Type = "Vector3",
			CanBeEdited = false,
		},
		Aim = {
			Description = "The direction this character is aiming.",
			Type = "Vector3",
			CanBeEdited = false,
		},
		ShiftLock = {
			Description = "Whether or not this character is ShiftLocking. Overridden by the Movement system based on the ShiftLockStack.",
			Type = "boolean",
			CanBeEdited = false,
		},
		Stamina = {
			Description = "How much stamina this character has from 0-1.",
			Type = "number",
			CanBeEdited = false,
		},
		Tired = {
			Description = "Whether or not the character is tired from using too much stamina.",
			Type = "boolean",
			CanBeEdited = false,
		},
		Sprinting = {
			Description = "Is this character sprinting?",
			Type = "boolean",
			CanBeEdited = false,
		},
		Sliding = {
			Description = "Is this character sliding?",
			Type = "boolean",
			CanBeEdited = false,
		},
		FlingMultiplier = {
			Description = "How much to multiply fling values by.",
			Type = "number",
			CanBeEdited = true,
		},
		MomentumBleed = {
			Description = "The amount to bleed momentum from a character.",
			Type = "number",
			CanBeEdited = true,
		},
		Healing = {
			Description = "Is this character passively healing?",
			Type = "boolean",
			CanBeEdited = false,
		},
		Emoting = {
			Description = "Is this character currently emoting?",
			Type = "boolean",
			CanBeEdited = false,
		},
		Stunned = {
			Description = "Is this character stunned from a weapon?",
			Type = "boolean",
			CanBeEdited = false,
		},
		DeathMessage = {
			Description = "The death message generated from the last damage event.",
			Type = "string",
			CanBeEdited = false,
		},
		DeathEffect = {
			Description = "The death effect to use.",
			Type = "string",
			CanBeEdited = false,
		},
		DamageType = {
			Description = "The damage type of the last damage event.",
			Type = "string",
			CanBeEdited = false,
		},
		LastDamageTime = {
			Description = "The time() this player was damaged.",
			Type = "number",
			CanBeEdited = false,
		},
		LastDamager = {
			Description = "The player who last damaged this player.",
			Type = "string",
			CanBeEdited = false,
		},
		LastAssistDamager = {
			Description = "The player who assisted in this player's last damage.",
			Type = "string",
			CanBeEdited = false,
		},
		LastMoveDirection = {
			Description = "The last non-zero move direction.",
			Type = "Vector3",
			CanBeEdited = false,
			CanBeNil = true,
		},
		StyleBoost = {
			Description = "Does this character currently have a style boost?",
			Type = "boolean",
			CanBeEdited = false,
		},
		LocalCharacter = {
			Description = "Set to true on characters that only exist locally.",
			Type = "boolean",
			CanBeEdited = false,
		},
		Team = {
			Description = "A string indicating what character this team is on. Players on the same team won't take damage, and players on the '' team (empty string) will be neutral.",
			Type = "string",
			CanBeEdited = false,
		}
	},
}

Tags.LocalPlayerCharacter = {
	Description = "A tag placed on the local player's character.",
	Notes = {
		"Only set on the client."
	},
	WorksOn = function(instance: Instance)
		assert(instance:HasTag("Character"),
			`{instance} must have the Character tag`
		)
	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.Player = {
	Description = "A tag placed on all players and AI.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance.Parent == game:GetService("Players"),
			`{instance} must be parented to game:GetService("Players")`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Nickname = {
			Description = "The nickname of this player.",
			Type = "string",
			CanBeEdited = true,
		},
		Color = {
			Description = "The color of this player.",
			Type = "Color3",
			CanBeEdited = true,
		},
		CameraZoom = {
			Description = "The current zoom of the camera.",
			Type = "number",
			CanBeEdited = false,
			CanBeNil = true
		},
		DataReceived = {
			Description = "Was loaded data from the server received on client?",
			Type = "boolean",
			CanBeEdited = false,
		},
		DataLoaded = {
			Description = "Is this player's data loaded?",
			Type = "boolean",
			CanBeEdited = false,
		},
		HotbarLoaded = {
			Description = "Is this player's hotbar script ready?",
			Type = "boolean",
			CanBeEdited = false,
		},
		LoadingScreenFinished = {
			Description = "Is the loading screen finished?",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true,
		},
		DoubleVotes = {
			Description = "Does this player have double votes?",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true
		},
		DoubleCoins = {
			Description = "Does this player have double coins?",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true
		},
		ExtraItemSlot = {
			Description = "Does this player have an extra item slot?",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true
		},
		CustomColor = {
			Description = "Can this player set a custom color?",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true
		},
		PrivateServerAdmin = {
			Description = "Does this player have the private server admin gamepass?",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true,
		},
		Alive = {
			Description = "Is the player's character alive and not nil?",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true,
		},
		Killstreak = {
			Description = "The player's current killstreak",
			Type = "number",
			CanBeEdited = false,
		},
		CanRespawn = {
			Description = "A special attribute set by RequestRespawn to indicate if respawn is on cooldown.",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true,
		},
		CanReset = {
			Description = "A special attribute set by RequestReset to indicate if reset is on cooldown.",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true,
		},
		VIP = {
			Description = "Does this player have VIP?",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true,
		},
		ShowHitboxes = {
			Description = "A special setting that lets this player see hitboxes",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ShowDebugAttributes = {
			Description = "A special setting that lets this player see debug attributes",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ShowChatTag = {
			Description = "Should this player's tag be shown in chat?",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true,
		},
		CameraMode = {
			Description = "The current CameraMode the player is in (Set by the AnimateCamera script) (Local only)",
			Type = "string",
			CanBeEdited = false,
			CanBeNil = true,
		},
		FreecamVerticalMovement = {
			Description = "Vertical movement of freecam set by touch buttons in the Spectate module",
			Type = "number",
			CanBeEdited = false,
			CanBeNil = true,
		},
		AllowTeamFling = {
			Description = "Can this player take fling from teammates props?",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true,
		},
	},
}

Tags.TooltipTarget = {
	Description = "A GuiObject that creates a tooltip when you hover over it.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Weld"),
			`{instance} must be a Weld`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		TooltipText = {
			Description = "The tooltip text to display.",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true,
		},
		TooltipItemKey = {
			Description = "The key of the item to display.",
			Type = "string",
			CanBeEdited = false,
			CanBeNil = true,
		},
		TooltipItemName = {
			Description = "The name of the item to display.",
			Type = "string",
			CanBeEdited = false,
			CanBeNil = true,
		},
		TooltipItemImage = {
			Description = "The rbxassetid image of the item to display.",
			Type = "string",
			CanBeEdited = false,
			CanBeNil = true,
		},
		TooltipItemRarity = {
			Description = "The string rarity of the item to use.",
			Type = "string",
			CanBeEdited = false,
			CanBeNil = true,
		},
		TooltipItemDescription = {
			Description = "The description of the item to use.",
			Type = "string",
			CanBeEdited = false,
			CanBeNil = true,
		}
	},
}

Tags.SpinMotor = {
	Description = "Make this Motor6D spin and bob.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Motor6D"),
			`{instance} must be a Motor6D`
		)
	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.Wick = {
	Description = "Adds wick particles.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Attachment"),
			`{instance} must be an Attachment`
		)
	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.BombCleanupIgnore = {
	Description = "Ignore on bomb cleanup",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.WickEffect = {
	Description = "A wick particle. Used to enable and disable certain effects.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		return true
	end,
	CanBeAdded = false,
	Attributes = {
		Color = {
			Description = "The color of this wick to use.",
			Type = "string",
			CanBeEdited = false,
			CanBeNil = true,
		},
	},
}

Tags.LocalPlayer = {
	Description = "A tag placed on the client's player.",
	Notes = {
		"Only set on the client."
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Player"),
			`{instance} must be a Player`
		)
	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.Prop = {
	Description = "A tag placed on all props.",
	Notes = {
		"The PrimaryPart of a prop is always defined."
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)
		assert(instance.PrimaryPart ~= nil,
			`{instance} must cannot have PrimaryPart nil`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		ItemKey = {
			Description = "If this prop was spawned by a PropSpawner, ItemKey will be set.",
			Type = "string",
			CanBeEdited = false,
			CanBeNil = true
		},
		Persistent = {
			Description = "Is this prop persistent? Persistent props never have assist owners.",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true
		},
		BlockTeleport = {
			Description = "Does this prop block teleportation with portals and other interactives?",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true
		}
	},
}

Tags.PropPlaceholder = {
	Description = "A part that will be replaced with the corresponding part upon loading a map.",
	Notes = {
		"Good for placing lots of repeated props on maps."
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.Tool = {
	Description = "A tag placed on all tools.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		local handle = instance:FindFirstChild("Handle")
		assert(handle ~= nil,
			`{instance} must have a child named Handle`
		)
		assert(handle:IsA("BasePart"),
			`{handle} must be a BasePart`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Icon = {
			Description = "The image this tool should display in hotbars.",
			Type = "string",
			CanBeEdited = false,
		},
		Grip = {
			Description = "The grip this tool should automatically rig with.",
			Type = "CFrame",
			CanBeEdited = false,
		},
		Owner = {
			Description = "The owner of this tool.",
			Type = "string",
			CanBeEdited = false,
		},
		Team = {
			Description = "The team this tool is associated with.",
			Type = "string",
			CanBeEdited = false,
		},
		CooldownGroup = {
			Description = "The cooldown group this tool is in. If empty, the tool does not share cooldowns.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		Enabled = {
			Description = "Is this tool enabled?",
			Type = "boolean",
			CanBeEdited = true,
		},
		Cooldown = {
			Description = "The cooldown for this tool.",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		Equipped = {
			Description = "Is this tool equipped?",
			Type = "boolean",
			CanBeEdited = false,
		},
		UseSingleTap = {
			Description = "On mobile, can this tool be equipped and activated in a single tap?",
			Type = "boolean",
			CanBeEdited = false,
		},
		Active = {
			Description = "A special attribute that dictates whether a tool is currently active and shouldn't be unequipped by secondary actions like sprinting.",
			Type = "boolean",
			CanBeEdited = false,
		},
		ItemKey = {
			Description = "If this tool was given by the server, indicates the item key in the inventory this tool corresponds to.",
			Type = "string",
			CanBeEdited = false,
			CanBeNil = true,
		},
	},
}

Tags.PlaySound = {
	Description = "This sound will be auto-played when it's loaded into the workspace.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Sound"),
			`{instance} must be a Sound`
		)
	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.PropSpawner = {
	Description = "A prop spawner type of tool.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:HasTag("Tool"),
			`{instance} must have the Tool tag`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Prop = {
			Description = "The prop that this tool spawns.",
			Type = "string",
			CanBeEdited = true,
		},
		Offset = {
			Description = "The offset the prop spawns at.",
			Type = "Vector3",
			CanBeEdited = true,
		},
		Owner = {
			Description = "The owner of this tool.",
			Type = "string",
			CanBeEdited = true,
		},
		Team = {
			Description = "The team for this tool's damage calculations.",
			Type = "string",
			CanBeEdited = true,
		},
		Throwable = {
			Description = "Whether this prop can be thrown or not.",
			Type = "boolean",
			CanBeEdited = true,
		},
		ThrowCanCharge = {
			Description = "Whether this throwable prop uses a throw that can charge up.",
			Type = "boolean",
			CanBeEdited = true,
		},
		CanCook = {
			Description = "Whether this prop's fuse can be lit before throwing.",
			Type = "boolean",
			CanBeEdited = true,
		},
		FuseLength = {
			Description = "The fuse length to use while cooking.",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		PitchedFuse = {
			Description = "Whether or not the fuse sound increases in pitch.",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		WalkSpeedMultiplier = {
			Description = "The walkspeed multiplier to use for this prop.",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ThrowOnUnequip = {
			Description = "Throw this prop on unequip?",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		OverloadJumpSpeed = {
			Description = "The speed for this prop's overload jump",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
	}
}

Tags.TimedDespawn = {
	Description = "Despawn after a certain amount of time and play an effect.",
	Notes = {
		"Lifetime should be set before the tag is given to the part.",
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Instance"),
			`{instance} must be a Instance`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Lifetime = {
			Description = "How long this model should exist for.",
			Type = "number",
			CanBeEdited = true,
		},
		DespawnParticles = {
			Description = "How long this model should exist for.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		DespawnSound = {
			Description = "How long this model should exist for.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
	},
}

Tags.RemoteExplosive = {
	Description = "A tag placed on remote explosives.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Owner = {
			Description = "The owner of this remote explosive.",
			Type = "string",
			CanBeEdited = true,
		},
		Team = {
			Description = "The team this prop is associated with.",
			Type = "string",
			CanBeEdited = true,
		},
		Stuck = {
			Description = "Is this remote explosive stuck to something?",
			Type = "boolean",
			CanBeEdited = false,
		},
		Destroy = {
			Description = "Destroy this remote explosive",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true,
		},
		Detonate = {
			Description = "Detonate this remote explosive",
			Type = "boolean",
			CanBeEdited = true,
		},
		ExplosionDamage = {
			Description = "How much damage does this explosive do?",
			Type = "number",
			CanBeEdited = true,
		},
		ExplosionRadius = {
			Description = "The radius of this explosive's blast.",
			Type = "number",
			CanBeEdited = true,
		},
		ExplosionParticles = {
			Description = "The name of the particle effect to use for explosions.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ExplosionSound = {
			Description = "The name of the sound to use for explosions.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		Power = {
			Description = "How much impulse power does this explosive have?",
			Type = "number",
			CanBeEdited = true,
		},
		DestroyMap = {
			Description = "Does this explosive destroy the map?",
			Type = "boolean",
			CanBeEdited = true,
		},
		DeathEffect = {
			Description = "The name of the death effect to use when this explosive blows somebody up.",
			Type = "string",
			CanBeEdited = true,
		},
		Sit = {
			Description = "Should this cause the character to sit?",
			Type = "boolean",
			CanBeEdited = true,
		},
		HighlightColor = {
			Description = "The color to use for the highlight",
			Type = "Color3",
			CanBeEdited = true,
		},
		DetonateBombs = {
			Description = "Does this remote explosive detonate bombs?.",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
	},
}

Tags.RemoteExplosiveTool = {
	Description = "The remote explosive tool",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = false,
	Attributes = {
		Deployed = {
			Description = "Is a remote explosive currently deployed?",
			Type = "boolean",
			CanBeEdited = false,
		},
		Prop = {
			Description = "The name of the prop to deploy",
			Type = "string",
			CanBeEdited = false,
		},
		UseDetonater = {
			Description = "Does this tool equip a detonater?",
			Type = "boolean",
			CanBeEdited = true,
		},
		DetonateCooldown = {
			Description = "The cooldown after detonation",
			Type = "number",
			CanBeEdited = true,
		},
		DeployCooldown = {
			Description = "The cooldown after deploying",
			Type = "number",
			CanBeEdited = true,
		},
	},
}

Tags.SpikeyBomb = {
	Description = "A tag placed on spikey bombs.",
	Notes = {
		"The model this is placed on must have the Bomb tag.",
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)
		assert(instance:HasTag("Bomb"),
			`{instance} must have theBomb tag`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		DoubleDonkDamage = {
			Description = "The amount of extra damage dealt by a double donk.",
			Type = "number",
			CanBeEdited = true,
		},
	},
}

Tags.FusionStar = {
	Description = "A tag placed on fusion stars.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a model`
		)
		assert(instance.PrimaryPart ~= nil,
			`{instance}.PrimaryPart cannot be nil`
		)
		assert(instance.PrimaryPart.Anchored == false,
			`{instance}.PrimaryPart must be anchored`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Damage = {
			Description = "How much damage this fusion star deals.",
			Type = "number",
			CanBeEdited = true,
		},
		DestroyMap = {
			Description = "Whether or not this fusion star destroys the map.",
			Type = "boolean",
			CanBeEdited = true,
		},
		DetonateBombs = {
			Description = "Does this fusion star detonate bombs?.",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ExplosionPower = {
			Description = "The explosion power of this fusion star (when Explode is set to true).",
			Type = "number",
			CanBeEdited = true,
		},
		ExplosionRadius = {
			Description = "The explosion radius of this fusion star (when Explode is set to true).",
			Type = "number",
			CanBeEdited = true,
		},
		ExplosionDamage = {
			Description = "The explosion damage of this fusion star.",
			Type = "number",
			CanBeEdited = true,
		},
		ExplosionParticles = {
			Description = "The name of the particle effect to use for explosions.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ExplosionSound = {
			Description = "The name of the sound to use for explosions.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		Owner = {
			Description = "The current owner of this fusion star.",
			Type = "string",
			CanBeEdited = true,
		},
		AssistOwner = {
			Description = "The assist owner of this fusion star.",
			Type = "string",
			CanBeEdited = true,
		},
		Team = {
			Description = "The team this FusionStar is associated with.",
			Type = "string",
			CanBeEdited = true,
		},
		Speed = {
			Description = "The speed this fusion star should move at.",
			Type = "number",
			CanBeEdited = true,
		},
		Target = {
			Description = "The current target (owner string) of this fusion star.",
			Type = "string",
			CanBeEdited = true,
		},
		UseTarget = {
			Description = "Is this fusion star following a target?",
			Type = "boolean",
			CanBeEdited = true,
		},
		Direction = {
			Description = "The current direction of this fusion star",
			Type = "Vector3",
			CanBeEdited = false,
		},
		DeathEffect = {
			Description = "The name of the death effect to use.",
			Type = "string",
			CanBeEdited = true,
		},
		Lifetime = {
			Description = "How long this fusion star should exist for.",
			Type = "number",
			CanBeEdited = true,
		},
		Progress = {
			Description = "The progress of this fusion star towards exploding [0-1].",
			Type = "number",
			CanBeEdited = true,
		},
	}
}

Tags.FuseTimer = {
	Description = "This part will have a fuse timer placed on it.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		FuseLength = {
			Description = "The length of this fuse in seconds.",
			Type = "number",
			CanBeEdited = true,
		},
		FuseDelay = {
			Description = "The time to delay before starting this fuse.",
			Type = "number",
			CanBeEdited = true,
		},
		FuseStyle = {
			Description = "The style of fuse to use.",
			Type = "string",
			CanBeEdited = true,
		},
		FuseColor = {
			Description = "The color of this fuse timer.",
			Type = "Color3",
			CanBeEdited = true,
		},
	}
}

Tags.Bomb = {
	Description = "A tag placed on all bombs.",
	Notes = {
		"A part named \"Bomb\" must be defined inside this model.",
		"The part named \"Bomb\" must be the model's PrimaryPart.",
		"The part named \"Bomb\" must be a sphere with the PhysicsProp tag.",
		"ImpulsePower only affects characters. Interactables and PhysicsProps will always receive the same amount of impulse.",
		"A BindableEvent named \"HitCharacter\" is placed in the bomb, firing whenever a character is hit.",
		"A BindableEvent named \"HitPart\" is placed in the bomb, firing whenever a part is hit.",
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)

		-- Make sure model is rigged correctly
		local bombPart = instance:FindFirstChild("Bomb")
		assert(bombPart ~= nil and bombPart:IsA("BasePart"),
			`{instance} must have a BasePart named Bomb`
		)
		assert(instance.PrimaryPart == bombPart,
			`{instance} must have PrimaryPart set to {bombPart}`
		)
		assert(bombPart:HasTag("PhysicsProp"),
			`{bombPart} must have the PhysicsProp tag`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		FuseLength = {
			Description = "The length of this bomb's fuse in seconds.",
			Type = "number",
			CanBeEdited = true,
		},
		PitchedFuse = {
			Description = "Whether or not the fuse increases in pitch.",
			Type = "boolean",
			CanBeEdited = true,
		},
		ExplosionDamage = {
			Description = "How much damage does this bomb do?",
			Type = "number",
			CanBeEdited = true,
		},
		ExplosionRadius = {
			Description = "The radius of this bomb's explosion.",
			Type = "number",
			CanBeEdited = true,
		},
		ExplosionParticles = {
			Description = "The name of the particle effect to use for explosions.",
			Type = "string",
			CanBeEdited = true,
		},
		ExplosionSound = {
			Description = "The name of the sound to use for explosions.",
			Type = "string",
			CanBeEdited = true,
		},
		Power = {
			Description = "How much impulse power does this bomb have?",
			Type = "number",
			CanBeEdited = true,
		},
		DestroyMap = {
			Description = "Does this bomb destroy the map?",
			Type = "boolean",
			CanBeEdited = true,
		},
		Owner = {
			Description = "The name of the player who spawned this bomb.",
			Type = "string",
			CanBeEdited = true,
		},
		AssistOwner = {
			Description = "The assist owner of this bomb (set on deflect).",
			Type = "string",
			CanBeEdited = true,
		},
		Team = {
			Description = "The team that this bomb is associated with",
			Type = "string",
			CanBeEdited = true,
		},
		DeathMessage = {
			Description = "The name of the death message to use when this bomb explodes.",
			Type = "string",
			CanBeEdited = true,
		},
		DeathEffect = {
			Description = "The name of the death effect to use when this bomb blows somebody up.",
			Type = "string",
			CanBeEdited = true,
		},
		Progress = {
			Description = "The progress of this bomb towards exploding [0-1].",
			Type = "number",
			CanBeEdited = true,
		},
		Detonate = {
			Description = "Detonate this bomb immediately?",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		DetonateRemoteExplosives = {
			Description = "Does this bomb detonate remote explosives?",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ExplosionOffset = {
			Description = "A hard coded explosion offset",
			Type = "Vector3",
			CanBeEdited = true,
			CanBeNil = true,
		},
		BreakRemoteExplosives = {
			Description = "Does this bomb break remote explosives? (no detonation)",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		DamageOwner = {
			Description = "Does this bomb's explosion damage the owner? (Default: true)",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
	},
}

Tags.ExplodingBarrel = {
	Description = "A tag placed on ExplodingBarrel parts.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)

		-- Must work as a bomb
		Tags.Bomb.WorksOn(instance)
	end,
	CanBeAdded = false,
	Attributes = Tags.Bomb.Attributes,
}

Tags.DangerZone = {
	Description = "Adds a highlighted forcefield around an area indicating it's dangerous.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = true,
	Attributes = {
		Color = {
			Description = "The color of this danger zone.",
			Type = "Color3",
			CanBeEdited = true,
		},
		Radius = {
			Description = "The radius of this danger zone.",
			Type = "number",
			CanBeEdited = true,
		},
	}
}

Tags.RandomForce = {
	Description = "Places a randomly changing horizontal force inside of a part.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = true,
	Attributes = {
		MinInterval = {
			Description = "The minimum amount of time for the random interval",
			Type = "number",
			CanBeEdited = true,
		},
		MaxInterval = {
			Description = "The maximum amount of time for the random interval",
			Type = "number",
			CanBeEdited = true,
		},
		Force = {
			Description = "The amount of force to use with random movement",
			Type = "number",
			CanBeEdited = true,
		}
	}
}

Tags.Car = {
	Description = "A car rigged up via attributes.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a BasePart`
		)
		assert(instance:FindFirstChildOfClass("VehicleSeat"),
			`{instance} have a child of class VehicleSeat`
		)
		assert(instance:FindFirstChild("Color"),
			`{instance} must have a child named Color`
		)
	end,
	CanBeAdded = true,
	Attributes = {
		Speed = {
			Description = "The speed of this car.",
			Type = "number",
			CanBeEdited = true,
		},
		TurnSpeed = {
			Description = "The turn speed of this car.",
			Type = "number",
			CanBeEdited = true,
		},
		Owner = {
			Description = "The owner of this car whose color to inherit.",
			Type = "string",
			CanBeEdited = true,
		},
		Team = {
			Description = "The team of this car whose color to inherit.",
			Type = "string",
			CanBeEdited = true,
		},
		Color = {
			Description = "The color this car should be.",
			Type = "Color3",
			CanBeEdited = true,
		}
	}
}

Tags.Booster = {
	Description = "Placed on a BasePart to make it a booster.",
	Notes = {
		"If a sound named \"Boost\" is placed inside the booster, the booster will play that sound instead of the default.",
		"Boosters send props flying in the direction that the front surface of the part faces.",
		"The Angle attribute will adjust the boost direction relative to the front of the part.",
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Part"),
			`{instance} must be a Part`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Sit = {
			Description = "Does this sit players?",
			Type = "boolean",
			CanBeEdited = true,
		},
		Speed = {
			Description = "How much speed does this booster add? Only used if UseTarget is false.",
			Type = "number",
			CanBeEdited = true,
		},
		Angle = {
			Description = "The angle at which props are sent flying. Only used if UseTarget is false.",
			Type = "number",
			CanBeEdited = true,
		},
		UseTarget = {
			Description = "Whether this booster should aim based on Target rather than Speed and Angle.",
			Type = "boolean",
			CanBeEdited = true,
		},
		Target = {
			Description = "The target to aim towards. Only used if UseTarget is true.",
			Type = "Vector3",
			CanBeEdited = true,
		},
		AirTime = {
			Description = "The amount of time for flung parts to be in the air for. Only used if UseTarget is true.",
			Type = "number",
			CanBeEdited = true,
		},
		Model = {
			Description = "The model to use for this booster",
			Type = "string",
			CanBeEdited = true,
		},
		CanDoubleJump = {
			Description = "Can the character double jump?",
			Type = "boolean",
			CanBeEdited = false,
		},
		HitboxHeight = {
			Description = "The height of the hitbox to use. Uses a default, fixed value if unset.",
			Type = "boolean",
			CanBeEdited = true,
		}
	},
}

Tags.Button = {
	Description = "Placed on a BasePart to make it a button.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Part"),
			`{instance} must be a Part`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Sit = {
			Description = "Is this button pressed?",
			Type = "boolean",
			CanBeEdited = true,
		},
		CanPropsActivate = {
			Description = "Can props press this button?",
			Type = "boolean",
			CanBeEdited = true,
		},
		CanCharactersActivate = {
			Description = "Can characters press this button?",
			Type = "boolean",
			CanBeEdited = true,
		},
		Model = {
			Description = "The model to use for this button.",
			Type = "string",
			CanBeEdited = true,
		},
		Owner = {
			Description = "The last owner that pressed this button.",
			Type = "string",
			CanBeEdited = false,
			CanBeNil = true
		},
		AssistOwner = {
			Description = "The assist owner passed by the prop that pressed this button, if any.",
			Type = "string",
			CanBeEdited = false,
			CanBeNil = true
		},
		Team = {
			Description = "The team of the last player who pressed this button.",
			Type = "string",
			CanBeEdited = false,
			CanBeNil = true
		},
		UseHull = {
			Description = "Does this button use a collision hull? Evaluates to true when undefined.",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		}
	},
}

Tags.Conveyor = {
	Description = "",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Part"),
			`{instance} must be a Part`
		)

		-- Make sure the beam is rigged correctly
		local beam = instance:FindFirstChild("ConveyorBeam")
		assert(beam ~= nil and beam:IsA("Beam"),
			`{instance} must have a Beam named ConveyorBeam`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Speed = {
			Description = "The speed of this conveyor.",
			Type = "number",
			CanBeEdited = true,
		}
	},
}

Tags.OwnerColor = {
	Description = "An instance that changes color depending on who the owner is and what team it's on.",
	Notes = {
		"Will recursively set the color of descendant parts when the color changes",
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Instance")
			or instance:IsA("Decal")
			or instance:IsA("Texture")
			or instance:IsA("Trail"),
			`{instance} must be a BasePart, a Decal, a Texture, or a Trail`
		)
	end,
	CanBeAdded = true,
	Attributes = {
		Owner = {
			Description = "The owner whose color to use.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		Team = {
			Description = "The team whose color to use.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		}
	},
}

Tags.Elevator = {
	Description = "",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Part"),
			`{instance} must be a Part`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Speed = {
			Description = "The speed of this elevator.",
			Type = "number",
			CanBeEdited = true,
		},
		TopDelay = {
			Description = "The delay at the top and bottom of this elevator.",
			Type = "number",
			CanBeEdited = true,
		},
		TopHeight = {
			Description = "The top height of this elevator.",
			Type = "number",
			CanBeEdited = true,
		},
		BottomHeight = {
			Description = "The bottom height of this elevator.",
			Type = "number",
			CanBeEdited = true,
		}
	},
}

Tags.Giver = {
	Description = "A tag placed on givers.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Part"),
			`{instance} must be a Part`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Model = {
			Description = "The base model that this giver should use.",
			Type = "boolean",
			CanBeEdited = true
		},
		RespawnTime = {
			Description = "The amount of time it takes for a tool to respawn.",
			Type = "number",
			CanBeEdited = true
		},
		PowerUp = {
			Description = "The powerup to be used.",
			Type = "number",
			CanBeEdited = true
		},
	},
}

Tags.Consumable = {
	Description = "A powerup that can be placed on a model.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)
		assert(instance.PrimaryPart)
	end,
	CanBeAdded = false,
	Attributes = {
		PowerUp = {
			Description = "The powerup to be used.",
			Type = "number",
			CanBeEdited = true
		},
	},
}

Tags.ControlPoint = {
	Description = "A control point.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)
		assert(instance.PrimaryPart,
			`{instance} must have a PrimaryPart defined`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		ArePlayersOnPoint = {
			Description = "Are players on the point?",
			Type = "boolean",
			CanBeEdited = false
		},
	},
}

Tags.TouchObject = {
	Description = "Indicates this part is set up as a touch object.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.Projectile = {
	Description = "A model that deals damage when it moves sufficiently fast",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a BasePart`
		)
		assert(instance.PrimaryPart ~= nil,
			`{instance}.PrimaryPart cannot be nil`
		)
	end,
	CanBeAdded = true,
	Attributes = {
		Owner = {
			Description = "The player who hit this projectile last.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		AssistOwner = {
			Description = "The assist owner of this projectile (set on deflect).",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		Team = {
			Description = "The team this projectile is associated with.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		DamageWithoutOwner = {
			Description = "Will this projectile deal damage with no owner?",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ProjectileDamage = {
			Description = "The damage this projectile deals.",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ProjectileSpeed = {
			Description = "The amount of speed required for this projectile to connect.",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ProjectileSit = {
			Description = "Should this projectile make people sit?",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ProjectileHitSound = {
			Description = "The name of the sound to use when this projectile connects.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ProjectileHitParticles = {
			Description = "The name of the particles to use when this projectile connects.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ProjectileIgnoreCooldown = {
			Description = "Does this projectile ignore character cooldowns?",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ProjectileDeathMessage = {
			Description = "The death message this projectile uses",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ProjectileHitboxRadius = {
			Description = "How far the hitbox extends out from the root part",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ProjectileHitboxDelay = {
			Description = "The delay before the hitbox activates",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ProjectileFlingCoefficient = {
			Description = "Multiplier for how much thing.",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		ProjectileSpeedRetainCoefficient = {
			Description = "What the projectile's velocity is multiplied by when a projectile hit connects.",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		DetonateOnImpact = {
			Description = "If set to true, the Detonate attribute is set on character impact.",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		DetonateBombs = {
			Description = "If set to true, the projectile tries to detonate bombs it hits.",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		UseProjectileEffects = {
			Description = "If set to false, skips projecilt effects.",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
	}
}

Tags.KillPart = {
	Description = "A tag placed on parts that deal damage.",
	Notes = {
		"The part must have the CanTouch property set to true.",
		"KillParts always have a cooldown of one second.",
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
		assert(instance.CanTouch == true,
			`{instance} must have CanTouch set to true`
		)
	end,
	CanBeAdded = true,
	Attributes = {
		Damage = {
			Description = "The amount of damage to deal.",
			Type = "number",
			CanBeEdited = true,
		},
		Owner = {
			Description = "The player who casted this KillPart.",
			Type = "string",
			CanBeEdited = true,
		},
		Team = {
			Description = "The team this KillPart is associated with.",
			Type = "string",
			CanBeEdited = true,
		},
		DamageType = {
			Description = "The type of damage this KillPart deals. Used to track death stats on the server. If you're not sure what to put here, leave this field blank.",
			Type = "string",
			CanBeEdited = true,
		},
		DamageCooldown = {
			Description = "The cooldown for this KillPart.",
			Type = "number",
			CanBeEdited = true,
		},
		RespectForcefield = {
			Description = "Does this damage part respect forcefields?",
			Type = "boolean",
			CanBeEdited = true
		},
		Badge = {
			Description = "The badge id to award.",
			Type = "number",
			CanBeEdited = false,
			CanBeNil = true,
		},
		DamageSound = {
			Description = "The name of the damage sound to use (if any). Found in the Assets.DamageSounds folder.",
			Type = "string",
			CanBeEdited = true
		},
		DeathMessage = {
			Description = "The name of the death message module to use.",
			Type = "string",
			CanBeEdited = true
		},
		DeathEffect = {
			Description = "The name of the death effect to use (if any).",
			Type = "string",
			CanBeEdited = true
		},
		DamageBoss = {
			Description = "Does this kill part damage bosses?",
			Type = "boolean",
			CanBeEdited = true
		},
		DamageOwner = {
			Description = "Does this kill part damage the owner?",
			Type = "boolean",
			CanBeEdited = true
		},
		ItemKey = {
			Description = "The item this KillPart should attribute damage to.",
			Type = "string",
			CanBeEdited = false,
			CanBeNil = true,
		},
	},
}

Tags.Piano = {
	Description = "",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)
	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.Obelisk = {
	Description = "",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)
		assert(instance.PrimaryPart ~= nil,
			`{instance}.PrimaryPart must be defined`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		AngeredBy = {
			Description = "Who angered this obelisk?",
			Type = "string",
			CanBeEdited = true,
		},
		AngerSpeed = {
			Description = "How fast the obelisk moves while it's angry",
			Type = "number",
			CanBeEdited = true,
		},
		HomeSpeed = {
			Description = "How fast the obelisk moves while traveling home.",
			Type = "number",
			CanBeEdited = true,
		},
		SpawnPosition = {
			Description = "Where the obelisk spawned.",
			Type = "Vector3",
			CanBeEdited = true,
		},
	},
}

Tags.Regen = {
	Description = "Regenerate the children of this instance until it's no longer a member of the workspace.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Instance"),
			`{instance} must be a Instance`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		RegenTime = {
			Description = "The amount of time between regens",
			Type = "number",
			CanBeEdited = true,
		},
	},
}

Tags.Portals = {
	Description = "A tag placed on pairs of portals.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)

		-- Make sure the portals are rigged correctly
		local portal1 = instance:FindFirstChild("Portal1")
		local portal2 = instance:FindFirstChild("Portal2")
		assert(portal1 ~= nil and portal1:IsA("Part"),
			`{instance} must have a Part named Portal1`
		)
		assert(portal2 ~= nil and portal2:IsA("Part"),
			`{instance} must have a Part named Portal2`
		)
		assert(portal1.CanCollide == false and portal1.CanTouch == true,
			`{instance} must have CanCollide set to false and CanTouch set to true`
		)
		assert(portal2.CanCollide == false and portal2.CanTouch == true,
			`{instance} must have CanCollide set to false and CanTouch set to true`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		PassivePortals = {
			Description = "This portal should not move the camera of the player when they go through it",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		FastPortals = {
			Description = "Should the camera point towards the direction the character is moving upon exit?",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
	},
}

Tags.Rail = {
	Description = "A rail rig.",
	Notes = {
		"Must contain numbered parts that go from [1-n], inclusive.",
		"There must be at least two numbered parts.",
		"The numbered parts should be anchored.",
		"The PrimaryPart must be the part named \"1\".",
		"The start and end parts must have an attachment named \"Control\".",
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)
		assert(instance:GetAttribute("NodeCount") == nil,
			`NodeCount must not be defined on {instance}`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Count = {
			Description = "The number of rails to use.",
			Type = "number",
			CanBeEdited = true,
		},
		Model = {
			Description = "The model to use. Types are \"Rail\", \"IndustrialRail\", and \"WoodRail\".",
			Type = "string",
			CanBeEdited = true,
		},
	},
}

Tags.SpleefBlock = {
	Description = "Make a block that can be destroyed by walking on it.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Part"),
			`{instance} must be a Part`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		IsBroken = {
			Description = "Is this spleef block currently broken?",
			Type = "boolean",
			CanBeEdited = false,
		},
	},
}

Tags.Turf = {
	Description = "A slippery block. Does not stop momentum.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.Preview = {
	Description = "Applied to preview models that should disappear on death.",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.StaticEffect = {
	Description = "An effect not meant to be turned on, off, or otherwise modified.",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = true,
	Attributes = {

	},
}

Tags.Bob = {
	Description = "Makes part bob up and down.",
	Notes = {
		"Only works if the part is anchored."
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
		assert(instance.Anchored == true,
			`{instance} must have Anchored set to true`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		BobAmount = {
			Description = "How much the part should bob up and down.",
			Type = "number",
			CanBeEdited = true,
		},
		BobPeriod = {
			Description = "The period of the bob in seconds.",
			Type = "number",
			CanBeEdited = true,
		},
	},
}

Tags.PlatformShadow = {
	Description = "Adds a platform style shadow",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"), `{instance} must be a BasePart`)
	end,
	CanBeAdded = true,
	Attributes = {

	},
}

Tags.ScrollingTexture = {
	Description = "Makes a texture scroll.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Texture"),
			`{instance} must be a Texture`
		)
	end,
	CanBeAdded = false,
	Attributes = {

	},
}

Tags.WorkspaceEffect = {
	Description = "Makes sure this effect is parented to a folder in the workspace.",
	Notes = {
		"This attribute exists because some glowing effects don't glow correctly when parented to characters."
	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = false,
	Attributes = {
		CanBeMoved = {
			Description = "Can this effect be moved yet?",
			Type = "boolean",
			CanBeEdited = false,
		}
	},
}

Tags.RocketEffect = {
	Description = "A rocket plume effect.",
	Notes = {
		"Only works on attachments."
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Attachment"),
			`{instance} must be an Attachment`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Power = {
			Description = "How big this rocket plume is.",
			Type = "number",
			CanBeEdited = true,
		},
		Enabled = {
			Description = "Is this rocket currently enabled?",
			Type = "boolean",
			CanBeEdited = true,
		},
		Length = {
			Description = "A length multiplier for this rocket plume.",
			Type = "number",
			CanBeEdited = true,
		},
		Speed = {
			Description = "The speed at which this rocket plume effect takes place.",
			Type = "number",
			CanBeEdited = true,
		},
		Chaos = {
			Description = "A multiplier for the squash and stretch of this rocket effect.",
			Type = "number",
			CanBeEdited = true,
		},
		Color = {
			Description = "The color of this rocket effect",
			Type = "Color3",
			CanBeEdited = true,
		},
	}
}

Tags.Rocket = {
	Description = "A rocket prop.",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = false,
	Attributes = {
		Speed = {
			Description = "The speed this rocket should move at",
			Type = "Vector3",
			CanBeEdited = false,
		},
		Direction = {
			Description = "The current direction of this rocket",
			Type = "Vector3",
			CanBeEdited = false,
		},
		RocketCharacterHitboxRadius = {
			Description = "How far the hitbox extends out from the root part",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		RocketMapHitboxRadius = {
			Description = "How wide the spherecast is for the rocket hitting the map",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
	}
}

Tags.Homing = {
	Description = "Sets the 'Homing' attribute to a unit vector pointing towards the nearest enemy player",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = true,
	Attributes = {
		Owner = {
			Description = "The owner of this homing prop. Homing props will not lock onto the owner.",
			Type = "string",
			CanBeNil = true,
			CanBeEdited = true,
		},
		Team = {
			Description = "The team this homing prop is associated with. Homing props will not lock onto characters of the same team.",
			Type = "string",
			CanBeNil = true,
			CanBeEdited = true,
		},
	}
}

Tags.Debris = {
	Description = "Gives the instance a debris effect indicating it's about to disappear",
	Notes = {
		"DebrisDuration should be set before the tag is given to the part.",
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"),
			`{instance} must be a BasePart`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		DebrisDuration = {
			Description = "How long until the part disappears",
			Type = "number",
			CanBeEdited = true,
		}
	}
}

Tags.Cannon = {
	Description = "A tag placed on cannons",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:HasTag("Tool"),
			`{instance} must have tag Tool`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Prop = {
			Description = "The prop this cannon fires",
			Type = "string",
			CanBeEdited = true,
		},
		RollProp = {
			Description = "Should the prop be rolled?",
			Type = "boolean",
			CanBeEdited = true,
		},
		Firing = {
			Description = "Is this cannon firing?",
			Type = "boolean",
			CanBeEdited = false,
		},
		Charging = {
			Description = "Is this cannon charging?",
			Type = "boolean",
			CanBeEdited = false,
		},
		MinChargeTime = {
			Description = "The minimum amount of time it takes for this cannon to fire",
			Type = "number",
			CanBeEdited = true,
		},
		MaxChargeTime = {
			Description = "The amount of time it takes for this cannon to charge up",
			Type = "number",
			CanBeEdited = true,
		},
		BaseSpeed = {
			Description = "The base speed this cannon fires at",
			Type = "number",
			CanBeEdited = true,
		},
		BonusSpeed = {
			Description = "The bonus speed this cannon fires at",
			Type = "number",
			CanBeEdited = true,
		},
		Variant = {
			Description = "The cannon variant that this cannon is",
			Type = "number",
			CanBeEdited = false,
		},
		WalkSpeedMultiplier = {
			Description = "The walkspeed coefficient for this weapon.",
			Type = "number",
			CanBeEdited = true,
		},
		PropOffset = {
			Description = "The offset the prop should spawn at",
			Type = "CFrame",
			CanBeEdited = true,
			CanBeNil = true,
		},
	},
}

Tags.Hammer = {
	Description = "A tag placed on hammers",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:HasTag("Tool"),
			`{instance} must have tag Tool`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Variant = {
			Description = "The variant that this Hammer is.",
			Type = "string",
			CanBeEdited = false,
		},
		MomentumBleed = {
			Description = "The momentum bleed this hammer should use.",
			Type = "number",
			CanBeEdited = true,
		},
		WalkSpeedMultiplier = {
			Description = "The walkspeed multiplier for this hammer.",
			Type = "number",
			CanBeEdited = true,
		},
		JumpPowerMultiplier = {
			Description = "The jump power multiplier for this hammer.",
			Type = "number",
			CanBeEdited = true,
		},
	},
}

Tags.Bat = {
	Description = "A tag placed on bats",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:HasTag("Tool"),
			`{instance} must have tag Tool`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Constants = {
			Description = "The constants table to use with this bat.",
			Type = "string",
			CanBeEdited = false,
		},
		ChargedCooldown = {
			Description = "The cooldown for this tool's charged ability.",
			Type = "number",
			CanBeEdited = true,
		},
	},
}

Tags.Gloves = {
	Description = "A tag placed on gloves",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:HasTag("Tool"),
			`{instance} must have tag Tool`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Variant = {
			Description = "The variant that these Gloves are.",
			Type = "string",
			CanBeEdited = false,
		},
		AirDashSpeed = {
			Description = "Air dash speed",
			Type = "number",
			CanBeEdited = true
		},
		AirDashAngle = {
			Description = "Air dash angle",
			Type = "number",
			CanBeEdited = true
		},
		GroundDashSpeed = {
			Description = "Ground dash speed",
			Type = "number",
			CanBeEdited = true
		},
		GroundDashDuration = {
			Description = "Ground dash duration",
			Type = "number",
			CanBeEdited = true
		},
	},
}

Tags.Buildable = {
	Description = "A tag placed on tools that build things",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:HasTag("Tool"),
			`{instance} must have tag Tool`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Variant = {
			Description = "What buildable variant this tool should use in code.",
			Type = "string",
			CanBeEdited = true,
		},
	},
}

Tags.TrowelStructure = {
	Description = "A tag placed on something that trowels can build",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Lifetime = {
			Description = "The amount of time this structure stays around for.",
			Type = "number",
			CanBeEdited = true,
		},
		BuildableCooldown = {
			Description = "The cooldown this structure has on the trowel.",
			Type = "number",
			CanBeEdited = false,
		},
	},
}

Tags.Structure = {
	Description = "A tag placed on structures that should be animated as they're built",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		BrickPlaceInterval = {
			Description = "The amount of time between bricks being placed.",
			Type = "number",
			CanBeEdited = true,
		},
		BuildVolume = {
			Description = "The volume to use for building structures (coefficient) (nil is 1).",
			Type = "number",
			CanBeEdited = false,
			CanBeNil = true,
		},
		UseWorldSpace = {
			Description = "The amount of time between bricks being placed.",
			Type = "number",
			CanBeEdited = false,
			CanBeNil = true,
		},
		AnimateJoints = {
			Description = "Whether or not the joints should be rigged and animated in.",
			Type = "boolean",
			CanBeEdited = false,
			CanBeNil = true,
		}
	},
}

Tags.BuildTool = {
	Description = "A tool that builds something",
	Notes = {
		"Tool must have the Buildable tag",
	},
	WorksOn = function(instance: Instance)
		assert(instance:HasTag("Tool"),
			`{instance} must have tag Tool`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Variant = {
			Description = "Which variety of BuildTool this tool is",
			Type = "string",
			CanBeEdited = false,
		},
	},
}

Tags.Trowel = {
	Description = "A tag placed on trowels",
	Notes = {
		"Tool must have the Buildable tag",
		"Trowels may use either a Prop or a Structure",
		"Props will be prioritized over structures",
		"If the structure is unset, a wall will be used",
	},
	WorksOn = function(instance: Instance)
		assert(instance:HasTag("Tool"),
			`{instance} must have tag Tool`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Prop = {
			Description = "The prop that this Trowel should use.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		Structure = {
			Description = "The structure that this Trowel should use.",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
		Range = {
			Description = "The maximum distance away from the character that a wall should be placed.",
			Type = "number",
			CanBeEdited = true,
		},
		BuildSpeed = {
			Description = "The speed multiplier at which to build",
			Type = "number",
			CanBeEdited = true,
		}
	},
}

Tags.PortalGun = {
	Description = "A tag placed on portal guns",
	Notes = {
		"Tool must have the Buildable tag",
	},
	WorksOn = function(instance: Instance)
		assert(instance:HasTag("Tool"),
			`{instance} must have tag Tool`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Range = {
			Description = "The maximum distance away from the character that a portal can be placed.",
			Type = "number",
			CanBeEdited = true,
		},
		PortalOpenDelay = {
			Description = "The time delay until the portals open.",
			Type = "number",
			CanBeEdited = true,
		},
		PortalDuration = {
			Description = "The duration the portals exist for.",
			Type = "number",
			CanBeEdited = true,
		}
	},
}

Tags.Portal = {
	Description = "Puts a portal effect on the front face of this part.",
	Notes = {
		"The portal effect will take on the color of the part.",
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Part"),
			`{instance} must be a Part`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		Model = {
			Description = "The model that this portal should use.",
			Type = "string",
			CanBeEdited = true,
		},
	},
}

Tags.Buildable = {
	Description = "A tag placed on everything that needs to be animated to be built.",
	Notes = {
		"Waits for the model then plays the effect"
	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("Model"),
			`{instance} must be a Model`
		)
	end,
	CanBeAdded = false,
	Attributes = {
		ChildCount = {
			Description = "How many children are in this buildable (used to wait for all children)",
			Type = "number",
			CanBeEdited = false,
		},
		BrickPlaceInterval = {
			Description = "How long should we wait between placing parts?",
			Type = "number",
			CanBeEdited = false,
		},
	}
}

Tags.PlatformerShadow = {
	Description = "A fake shadow that appears under players and props.",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = true,
	Attributes = {

	}
}

Tags.Shield = {
	Description = "Shield tool.",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = true,
	Attributes = {

	}
}

Tags.Plates = {
	Description = "Disappearing plates. All children that are BaseParts start fading in and out.",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = true,
	Attributes = {

	}
}

Tags.AttributeWarning = {
	Description = "A tag that indicates there's an incorrectly defined attribute on a certain tagged instance",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = false,
	Attributes = {

	}
}

Tags.TagWarning = {
	Description = "A tag that indicates there's an extra undefined tag on some Instance",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = false,
	Attributes = {

	}
}

Tags.Anvil = {
	Description = "Signifies this item is a heavy anvil. Used in the Hammers script to push with an Explosion fling on a Rocket Hammer full charge.",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = false,
	Attributes = {

	}
}

Tags.EventSpawnLocation = {
	Description = "Used for spawning special items during events. Currently unused.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"), `{instance} must be a BasePart`)
	end,
	CanBeAdded = false,
	Attributes = {

	}
}

Tags.HeatEffect = {
	Description = "A heat effect.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:FindFirstChild("Decal"), `{instance} must have a Decal inside of it`)
	end,
	CanBeAdded = false,
	Attributes = {
		HeatEnabled = {
			Description = "Is this heat effect enabled?",
			Type = "boolean",
			CanBeEdited = true,
		},
		HeatColor = {
			Description = "The color of this heat effect",
			Type = "Color3",
			CanBeEdited = true,
		},
	}
}

Tags.SpectatePart = {
	Description = "A part that can be spectated like a player.",
	Notes = {

	},
	WorksOn = function(instance: Instance)
		assert(instance:IsA("BasePart"), `{instance} must be a BasePart`)
	end,
	CanBeAdded = true,
	Attributes = {
		LockCamera = {
			Description = "Does the camera CFrame itself to this part's location?",
			Type = "boolean",
			CanBeEdited = true,
			CanBeNil = true,
		},
		Order = {
			Description = "The ordering for this spectate part",
			Type = "number",
			CanBeEdited = true,
			CanBeNil = true,
		},
		Nickname = {
			Description = "The nickname of this part being spectated",
			Type = "string",
			CanBeEdited = true,
			CanBeNil = true,
		},
	}
}

Tags.Debug = {
	Description = "Show all tags and attributes on an instance.",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = true,
	Attributes = {

	}
}

Tags.OwnedInstance = {
	Description = "An instance with ownership attributes.",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = true,
	Attributes = {
		Owner = {
			Description = "The owner of this instance.",
			Type = "string",
			CanBeEdited = true,
		},
		AssistOwner = {
			Description = "The assist owner of this instance.",
			Type = "string",
			CanBeEdited = true,
		},
		Team = {
			Description = "The team this instance is associated with.",
			Type = "string",
			CanBeEdited = true,
		},
	}
}

Tags.IceCube = {
	Description = "An instance that can be melted by FusionStars.",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = true,
	Attributes = {

	}
}

Tags.ShootingStar = {
	Description = "A ShootingStar (for effects)",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = true,
	Attributes = {

	}
}

Tags.BlockTeleport = {
	Description = "This instance is blocked from going through portals.",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = true,
	Attributes = {

	}
}

Tags.GlueHorse = {
	Description = "A sticky object that holds onto props.",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = true,
	Attributes = {

	}
}

Tags.RocketGloves = {
	Description = "Special tag for the RocketGloves tool",
	Notes = {

	},
	WorksOn = function(instance: Instance)

	end,
	CanBeAdded = true,
	Attributes = {

	}
}

return {
	Tags = Tags,
}
