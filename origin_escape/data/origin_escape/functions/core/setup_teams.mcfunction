team add red
team modify red color red
team modify red friendlyFire false
team modify red collisionRule never
team modify red seeFriendlyInvisibles false

team add yellow
team modify yellow color yellow
team modify yellow friendlyFire false
team modify yellow collisionRule never
team modify yellow seeFriendlyInvisibles false

team add green
team modify green color green
team modify green friendlyFire false
team modify green collisionRule never
team modify green seeFriendlyInvisibles false

team add blue
team modify blue color blue
team modify blue friendlyFire false
team modify blue collisionRule never
team modify blue seeFriendlyInvisibles false

#white team members have not joined any team above, they do not play the game if it has started
#people who do not have team value are considered new comers, who will be treated and then join white team
team add white "audience"
team modify white color white
team modify white friendlyFire true
team modify white collisionRule never
team modify white seeFriendlyInvisibles true