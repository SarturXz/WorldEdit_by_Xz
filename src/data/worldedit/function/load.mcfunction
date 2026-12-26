from worldedit:data import storage

say datapack cargado

storage.bloque = "minecraft:stone"

scoreboard players reset * we.we_x1
scoreboard players reset * we.we_y1
scoreboard players reset * we.we_z1

scoreboard players reset * we.we_x2
scoreboard players reset * we.we_y2
scoreboard players reset * we.we_z2

kill @e[type=minecraft:block_display,tag=we_marca]