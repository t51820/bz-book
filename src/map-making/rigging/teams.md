# Teams

Teams are rigged by placing `Team` instances in the `Teams` folder of your map collection. Change the name of the team by setting the instances `.Name` property and the color by changing the `.Color` property.

To enable teamkilling, set the `CanTeamKill` attribute on the map collection to `true`.

To set the starting team that players are on, set the `StartingTeam` attribute to the name of the starting team. If you misspell the name of the starting team or don't set it, players will be evenly distributed across all teams.

You can add SpawnLocations to maps as if you were editing a normal game. Changing teams with SpawnLocations is also supported.
