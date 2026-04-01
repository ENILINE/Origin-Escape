**[简体中文](README.md)** | **English**

# Origin Escape

> 🎮 A Minecraft datapack game developed for MCSRer.

## Introduction to Rules

A group of players are divided into no more than **four teams**, and they set out simultaneously in the same 1.16.1 random seed, aiming to **stay away from the origin** as quickly as possible. At regular intervals, the game will calculate the distance of the player who is furthest from the origin in each team. Based on the ranking, each team will receive a certain score reward, and the total scores will be compared at the end.

Specifically, the four teams are spawned at (±10000, 0) and (0, ±10000) respectively. **Settlements** occur every 3 minutes, during which the teams ranked 1-4 receive 4, 3, 2, and 1 point respectively. The distance is determined using `max(|x|,|z|)`, and this value is announced to all players during the settlement for the player in each team who is furthest from the spawn point. **The game lasts for 90 minutes**, with a total of 30 settlements. At the end of the game, the farthest team receives an additional 10 points. Players can use the command to **teleport** to a random teammate who is more than 10000 blocks away.

## Download and Usage
* [Click to download the latest version](https://github.com/ENILINE/Origin-Escape/releases/latest) 
* Download instructions: Download `origin_escape.zip` from the Assets file list
* Usage: 
  * Open Java Edition Minecraft 1.16.1
  * Create a world with a random seed and cheats enabled, then exit
  * Open the save folder of that world, extract `origin_escape.zip` and move it into the `datapacks` folder
  * Make sure your directory structure looks like this:
```
    .minecraft
    └── saves
        └── YOUR_WORLD_NAME_HERE(eg: Random Speedrun #547650)
            └── datapacks
                └── origin_escape
                    ├── data
                    └── pack.mcmeta
```

* * Enter the world and run the command `/reload` (if needed), then you should be teleported to the origin lobby. 
  * Open to LAN (survival, cheat disabled)

## Learn More

* **For detailed content, please visit [Bilibili column](https://www.bilibili.com/opus/1101329356768149510).** ~~Though it's written in Chinese~~
* This project is developed solely by me, and as I am learning the command and data packets from scratch, there may be quite a few bugs.
* The project was initiated on July 21, 2025, completed version 1.0 on August 14, 2025, and completed version 1.1 on October 9, 2025.
* Due to personal academic reasons, updates have been temporarily suspended. I'm very sorry about that.The plans that have been shelved include, but are not limited to:
  * Fixed a relatively serious bug (which caused the countdown progress bar to disappear, probably due to recursive recursion exceeding the instruction length limit)
  * Utilized localized text components to accommodate more languages. Regretfully I realized this after development, so **this game only supports Chinese. However, if you are interested in playing, please be sure to contact me, and I will translate it immediately. Barring any unforeseen circumstances, I will respond within about a day.**
  * Delved deeper into data pack development, ~~revising some of the initial data pack code that was written like a mess.~~
  * Adapted to the latest version and lowered the requirements for speedrunning techniques, aiming to promote it to a wider audience of ordinary Minecraft players
  * Operated this game more deeply, with more new ideas...
* Contact the author:  

  * Email: 1323152639@qq.com

  * QQ: 1323152639

  * Bilibili: [备长中线](https://space.bilibili.com/523408896) [我与蛐蛐不共戴天](https://space.bilibili.com/3546968154442348)