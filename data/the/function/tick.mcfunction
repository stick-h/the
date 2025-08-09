scoreboard objectives add uuid0 dummy
scoreboard objectives add uuid1 dummy
scoreboard objectives add uuid2 dummy
scoreboard objectives add uuid3 dummy
scoreboard objectives add tnt dummy
scoreboard objectives add fire dummy
scoreboard objectives add creative dummy

scoreboard players set @a uuid0 0
scoreboard players set @a uuid1 0
scoreboard players set @a uuid2 0
scoreboard players set @a uuid3 0
tag @a remove creeper
tag @a remove creative

tag @a[nbt={equipment:{head:{id:"minecraft:creeper_head"},offhand:{id:"minecraft:tnt"}}}] add creeper
execute as @a[tag=creeper] store result score @s uuid0 run data get entity @s UUID[0]
execute as @a[tag=creeper] store result score @s uuid1 run data get entity @s UUID[1]
execute as @a[tag=creeper] store result score @s uuid2 run data get entity @s UUID[2]
execute as @a[tag=creeper] store result score @s uuid3 run data get entity @s UUID[3]
tag @a[nbt={playerGameType:1}] add creative

execute as @e[type=arrow] store result score @s fire run data get entity @s Fire
execute as @e[type=arrow,tag=!checked] store result score @s uuid0 run data get entity @s Owner[0]
execute as @e[type=arrow,tag=!checked] store result score @s uuid1 run data get entity @s Owner[1]
execute as @e[type=arrow,tag=!checked] store result score @s uuid2 run data get entity @s Owner[2]
execute as @e[type=arrow,tag=!checked] store result score @s uuid3 run data get entity @s Owner[3]

execute at @e[type=arrow,tag=!checked] run execute at @a[distance=..10] run execute as @e[type=arrow,tag=!checked,distance=..10] if score @s uuid0 = @p uuid0 run scoreboard players add @s tnt 1
execute at @e[type=arrow,tag=!checked] run execute at @a[distance=..10] run execute as @e[type=arrow,tag=!checked,distance=..10] if score @s uuid1 = @p uuid1 run scoreboard players add @s tnt 1
execute at @e[type=arrow,tag=!checked] run execute at @a[distance=..10] run execute as @e[type=arrow,tag=!checked,distance=..10] if score @s uuid2 = @p uuid2 run scoreboard players add @s tnt 1
execute at @e[type=arrow,tag=!checked] run execute at @a[distance=..10] run execute as @e[type=arrow,tag=!checked,distance=..10] if score @s uuid3 = @p uuid3 run scoreboard players add @s tnt 1

tag @e[type=arrow,tag=!checked,scores={tnt=4}] add tnt
execute at @e[type=arrow,tag=tnt,tag=!checked] run execute at @a[distance=..10] run execute as @e[type=arrow,tag=!checked,distance=..10] if score @s uuid3 = @p[tag=!creative] uuid3 run clear @p tnt 1
tag @e[type=arrow,tag=!checked] add checked

execute as @e[type=arrow,tag=tnt,scores={fire=1..}] run data modify entity @s damage set value 0.1d
execute as @e[type=arrow,tag=tnt,scores={fire=1..}] run data modify entity @s PierceLevel set value 1b
execute as @e[type=arrow,tag=tnt,scores={fire=..0}] run data modify entity @s damage set value 2.0d
execute as @e[type=arrow,tag=tnt,scores={fire=..0}] run data modify entity @s PierceLevel set value 0b

execute at @e[type=arrow,tag=tnt,nbt={inGround:1b},scores={fire=1..}] run summon tnt ~ ~ ~ {fuse:0}
execute as @e[type=arrow,tag=tnt,nbt={inGround:1b},scores={fire=1..}] run kill @s

execute at @e[nbt={HurtTime:10s},type=!player] if entity @e[type=arrow,tag=tnt,distance=..4,scores={fire=1..}] run summon tnt ~ ~ ~ {fuse:0}
execute at @e[nbt={HurtTime:10s},type=!player] run execute as @e[type=arrow,tag=tnt,distance=..4,scores={fire=1..}] run kill @s

execute at @a[nbt={HurtTime:9s}] if entity @e[type=arrow,tag=tnt,distance=..4,scores={fire=1..}] run summon tnt ~ ~ ~ {fuse:0}
execute at @a[nbt={HurtTime:9s}] run execute as @e[type=arrow,tag=tnt,distance=..4,scores={fire=1..}] run kill @s