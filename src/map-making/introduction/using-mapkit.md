# Using MapKit

To use MapKit, insert it into Roblox Studio, make your changes, and upload the model to Roblox as a free model. Copy the model's id and paste it into Blast Zone's map loader.
<!-- more -->

# Step-by-step Guide

First, you will want to get the MapKit model on Roblox.
Go to [this link](https://create.roblox.com/store/asset/112089260014281) and add it to your inventory.

![The MapKit model on Roblox](images/mapkit-model.png)

## Load MapKit into Studio

Then, you'll want to open Roblox Studio, open a new place, open the Toolbox, and insert the MapKit model into your game.
You'll see a new folder called `MapCollection` in the workspace.

![The MapKit model inserted into an empty place in Roblox Studio](images/mapkit-in-studio.png)

This template is pre-configured to be imported into Blast Zone without any extra work.
It's important not to change the names or parenting of any instances outside of the `Map`, `CustomProps`, and `Teams` folder, or else your map won't load.

## Upload MapKit to Roblox

To load your map into Blast Zone, you'll need to upload it to Roblox as a free model.
To do this, right click on `MapCollection`, then on the dropdown buttons "Save/Export" > "Save to Roblox".

![The MapKit model selected in the workspace with the right-click drop-down menu next to it. The mouse is hovered over Save/Export](images/mapkit-save-to-roblox.png)

Roblox Studio will open a new window called "Asset Configuration".
Make sure you set "Asset Category" to "Model" then click on the blue "Save" button.

![The Asset Configuration window. Make sure you change the map's title, change the asset category to "Model", then click on the blue Save button](images/mapkit-asset-configuration.png)

After a few moments, your new map will be uploaded to Roblox.
It will give you two links and a long number, the model's id. 
Copy this id, we will use it to import the map into Blast Zone.

![A window with the newly uploaded map and green text that says "Successfully submitted!". Make sure you copy the model's ID so you can insert it into Blast Zone](images/mapkit-uploaded.png)

## Make Your Map Public

To import your map into Blast Zone, you'll need to make your model a free asset that anybody can use.
This means other players will be able to open it in Studio and edit it, but more importantly, it means that Blast Zone will be able to import it.
Skipping this step will prevent Blast Zone from being able to import your map.

1. First, click on the link below "You map find your asset in Toolbox or on web"
2. Then, click on the button with the three dots and click on "Configure Asset"
3. Scroll down, and click on the toggle switch next to "Distribute on Creator Store". This will make your model public.
4. Scroll to the bottom of the page and click on the blue button that says "Save Changes". Your model will now be public

![The newly uploaded map window with a red box surrounding the map's link on create.roblox.com](images/mapkit-configure-model-1.png)
![The new map's model on create.roblox.com with "Configure Asset" selected from the drop-down menu](images/mapkit-configure-model-2.png)
![The new map's configuration page on create.roblox.com. Under the "Distribute" section, make sure the 
"Distribute on Creator Store" option is switched on, then click on "Save Changes"](images/mapkit-configure-model-3.png)

## Before Importing 

Before you can import your map, make sure that you meet all the [prerequisites](../introduction#prerequisites) or else you won't have the "Load map from asset id" button.

## Import Your Map

Join a private server you own, open the "Cheats" menu on the main menu, scroll down to the bottom, and click the "Load" button next to "Load map from asset id".
You will be greeted with a special prompt to paste in your map's model id.
Paste the number you saved from earlier, and click "Load".

![In Blast Zone, open the admin menu and find the "Load custom map" button. Insert the ID of your map and click on "Select". The map will be imported into the game](images/mapkit-import.png)

If you did everything right, your map will load into the game. 

![A screenshot of the MapKit loaded into Blast Zone](images/mapkit-in-game.png)

Congratulations! You have successfully imported your first map.
