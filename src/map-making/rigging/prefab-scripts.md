# Prefab scripts

Prefab scripts are a way to add scripts to your map. They are rigged with the `PrefabScript` tag.

<!-- more -->

## ButtonSpawner

Spawns a prop on any parts named "Spawner" in the same model as the ButtonSpawner. 
Responds to all buttons in the same model, putting them on cooldown for 5 seconds or whatever the "Cooldown" attribute on the button is.

![The Buttons model selected in MapKit. This is configured to use the ButtonSpawner prefab script.](images/button-spawner-rigging.png)
