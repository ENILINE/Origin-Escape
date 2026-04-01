clear @s
give @s minecraft:written_book{title: "原点逃逸指南", author: "ENILINE", pages: ["{\"text\": \"欢迎来到原点逃逸！\\n请加入一个队伍，游戏开始\\n后和队友一起尽快远离原点\\n\\n每隔3分钟，离原点最远的队\\n伍将获得4分，二、三、四名\\n将获得3、2、1分\\n\\n结算时只计算队内离原点最\\n远的队员。建议分1人立刻开\\n跑，其余队员发育\\n\\n与原点的距离为切比雪夫距\\n离，即max(|x|,|z|)，建议沿\\n\"}", "{\"text\": \"坐标轴跑\\n\\n4个队伍将分别出生在(±10\\n000,0),(0,±10000)\\n\\n游戏时长90分钟，共结算30\\n次。游戏结束时最远的队伍\\n额外获得10分\\n\\n你可以使用 /trigger tp \\nset 1传送至与你距离大于1\\n0000的一名随机队友处。善\\n用这个指令，这是团队的上\\n限所在！\\n\"}", "{\"text\": \"\\n点击(0,0)处的按钮以开始游\\n戏\\n\\nThat's all! Glhf.\\n\\n数据包作者：ENILINE\\nB站关注备长中线，谢谢喵\\n\"}"]}
team join white @s
tp @s 0 200 0 -90 0
gamemode adventure @s
effect clear @s
advancement revoke @s everything
scoreboard players set @s end_game_options 0
scoreboard players set @s tp 0
effect give @s resistance 1000000 5 true
effect give @s saturation 1000000 0 true
effect give @s weakness 1000000 0 true
effect give @s glowing 1000000 0 true
