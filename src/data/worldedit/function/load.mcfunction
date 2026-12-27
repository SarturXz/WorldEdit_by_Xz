from worldedit:data import storage

#Mi loco por qué mrd github no me deja hacer releases normales????

say datapack cargado

storage.bloque = "minecraft:stone"

scoreboard players reset * we.we_x1
scoreboard players reset * we.we_y1
scoreboard players reset * we.we_z1

scoreboard players reset * we.we_x2
scoreboard players reset * we.we_y2
scoreboard players reset * we.we_z2

scoreboard players reset * we.we_min_x
scoreboard players reset * we.we_min_y
scoreboard players reset * we.we_min_z

scoreboard players reset * we.we_tamano_x
scoreboard players reset * we.we_tamano_x
scoreboard players reset * we.we_tamano_x

kill @e[type=minecraft:block_display,tag=we_marca]
