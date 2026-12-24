execute at @a[tag=aura_user,limit=1] as @e[type=marker,tag=aura_ring,limit=1] at @s run tp @s ~ ~0.1 ~ ~20 ~
execute at @e[type=marker,tag=aura_ring] run particle minecraft:flame ^ ^ ^4 0 0 0 0 1 force
scoreboard players add @a[tag=aura_user] aura_timer 1
execute as @a[tag=aura_user,scores={aura_timer=15..}] at @s store success score @s aura_timer run damage @e[type=!player,type=!item,type=!marker,type=!experience_orb,distance=..4,sort=nearest,limit=1] 4 minecraft:player_attack by @s
scoreboard players add @a[tag=aura_user] aura_dot 1
execute as @a[tag=aura_user,scores={aura_dot=10..}] at @s store success score @s aura_dot run damage @e[type=!player,type=!item,type=!marker,type=!experience_orb,distance=..4] 1 minecraft:on_fire by @s
