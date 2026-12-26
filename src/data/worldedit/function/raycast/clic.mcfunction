from worldedit:scoreboards import pasos, agachado, id, x1, y1, z1, x2, y2, z2, min_x, min_y, min_z, tamano_x, tamano_y, tamano_z, marca1, marca2, destino_x, fin_x, pincel_min_x, pincel_min_y, pincel_min_z, tamano_pincel
from worldedit:data import storage, player
from worldedit:mensaje import mensaje_seleccion

dueno = "@a[tag=we_caster, limit=1]"

def guardar_tamano():
    storage.min_x = min_x["@s"]
    storage.min_y = min_y["@s"]
    storage.min_z = min_z["@s"]

    storage.tamano_x = tamano_x["@s"]
    storage.tamano_y = tamano_y["@s"]
    storage.tamano_z = tamano_z["@s"]

    destino_x["@s"] = id["@s"] * 64
    fin_x["@s"] = destino_x["@s"] + tamano_x["@s"]

    storage.fin_x = fin_x["@s"]
    storage.destino_x = destino_x["@s"]

function ./preparar_restaurar:
    guardar_tamano()

    function ./deshacer with storage worldedit:data

function ./preparar_deshacer:
    min_x["@s"] = x1["@s"]
    min_y["@s"] = y1["@s"]
    min_z["@s"] = z1["@s"]

    scoreboard players operation @s we.we_min_x < @s we.we_x2
    scoreboard players operation @s we.we_min_y < @s we.we_y2
    scoreboard players operation @s we.we_min_z < @s we.we_z2

    tamano_x["@s"] = x1["@s"]
    tamano_y["@s"] = y1["@s"]
    tamano_z["@s"] = z1["@s"]

    scoreboard players operation @s we.we_tamano_x > @s we.we_x2
    scoreboard players operation @s we.we_tamano_y > @s we.we_y2
    scoreboard players operation @s we.we_tamano_z > @s we.we_z2

    tamano_x["@s"] -= min_x["@s"]
    tamano_y["@s"] -= min_y["@s"]
    tamano_z["@s"] -= min_z["@s"]

    guardar_tamano()

    scoreboard players set @s we.we_respaldo_ok 0
    execute if score @s we.we_tamano_x matches ..63 if score @s we.we_tamano_z matches ..63 store success score @s we.we_respaldo_ok run function worldedit:raycast/respaldar with storage worldedit:data

function ./preparar_llenado:
    unless dimension minecraft:overworld:
        return run tellraw @s {text:"Solo funciona en el Overworld",color:"red"}

    unless score @s we.we_x1 matches -2147483648..:
        return run tellraw @s {text:"Falta el punto A",color:"red"}
    unless score @s we.we_x2 matches -2147483648..:
        return run tellraw @s {text:"Falta el punto B",color:"red"}
        
    storage.x1 = x1["@s"]
    storage.y1 = y1["@s"]
    storage.z1 = z1["@s"]

    storage.x2 = x2["@s"]
    storage.y2 = y2["@s"]
    storage.z2 = z2["@s"]

    function ./preparar_deshacer

    execute if score @s we.we_respaldo_ok matches 0 run scoreboard players reset @s we.we_tamano_x
    execute if score @s we.we_respaldo_ok matches 0 run return run tellraw @s {text:"No se pudo respaldar el área (máximo 64×64), no se rellenó",color:"red"}

    function worldedit:raycast/clic/rellenar with storage worldedit:data

function ./respaldar:
    $return run clone from minecraft:overworld $(x1) $(y1) $(z1) $(x2) $(y2) $(z2) to worldedit:respaldo $(destino_x) 0 0

function ./deshacer:
    $clone from worldedit:respaldo $(destino_x) 0 0 $(fin_x) $(tamano_y) $(tamano_z) to minecraft:overworld $(min_x) $(min_y) $(min_z)

function ~/rellenar:
    $fill $(x1) $(y1) $(z1) $(x2) $(y2) $(z2) $(bloque) $(modo)

function ./cargar_coordenadas:
    if score @a[tag=we_caster, limit=1] we.we_agachado matches 1..:
        x2[dueno] = player.Pos[0]
        y2[dueno] = player.Pos[1]
        z2[dueno] = player.Pos[2]
        
        tellraw @a[tag=we_caster,limit=1] {text:"[Bloque 2 seleccionado]",bold:true,italic:true,color:"gold",hover_event:{action:"show_text",value:[{text:"X: ",bold:true,color:"yellow"}, {score:{name:"@a[tag=we_caster,limit=1]",objective:"we.we_x2"},bold:true,color:"yellow"}, {text:" Y: ",bold:true,color:"yellow"}, {score:{name:"@a[tag=we_caster,limit=1]",objective:"we.we_y2"},bold:true,color:"yellow"}, {text:" Z: ",bold:true,color:"yellow"}, {score:{name:"@a[tag=we_caster,limit=1]",objective:"we.we_z2"},bold:true,color:"yellow"}]}}
        
        #as @e[type=minecraft:block_display,tag=we_p2]:
           #if score @s we.we_id = @a[tag=we_caster,limit=1] we.we_id:
                #kill @s

        marca2[dueno] += 1
        execute align xyz run summon minecraft:block_display ~ ~ ~ {Tags:["we_p2", "we_marca", "we_nuevo"],block_state:"minecraft:orange_stained_glass", Glowing:1b,transformation:{translation:[-0.01f,-0.01f,-0.01f],scale:[1.02f,1.02f,1.02f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}, brightness:{sky:15,block:15}}

        id["@e[type=minecraft:block_display,tag=we_nuevo]"] = id[dueno]
        marca2["@e[type=minecraft:block_display,tag=we_nuevo]"] = marca2[dueno]
        
        tag @e[type=minecraft:block_display,tag=we_nuevo] remove we_nuevo


    if score @a[tag=we_caster, limit=1] we.we_agachado matches 0:
        x1[dueno] = player.Pos[0]
        y1[dueno] = player.Pos[1]
        z1[dueno] = player.Pos[2]
        
        tellraw @a[tag=we_caster,limit=1] {text:"[Bloque 1 seleccionado]",bold:true,italic:true,color:"aqua",hover_event:{action:"show_text",value:[{text:"X: ",bold:true,color:"yellow"}, {score:{name:"@a[tag=we_caster,limit=1]",objective:"we.we_x1"},bold:true,color:"yellow"}, {text:" Y: ",bold:true,color:"yellow"}, {score:{name:"@a[tag=we_caster,limit=1]",objective:"we.we_y1"},bold:true,color:"yellow"}, {text:" Z: ",bold:true,color:"yellow"}, {score:{name:"@a[tag=we_caster,limit=1]",objective:"we.we_z1"},bold:true,color:"yellow"}]}}
        
        marca1[dueno] += 1
        #as @e[type=minecraft:block_display,tag=we_p1]:
            #if score @s we.we_id = @a[tag=we_caster,limit=1] we.we_id:
                #kill @s
                
        execute align xyz run summon minecraft:block_display ~ ~ ~ {Tags:["we_p1", "we_marca", "we_nuevo"],block_state:"minecraft:light_blue_stained_glass", Glowing:1b, transformation:{translation:[-0.01f,-0.01f,-0.01f],scale:[1.02f,1.02f,1.02f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}, brightness:{sky:15,block:15}}
        
        id["@e[type=minecraft:block_display,tag=we_nuevo]"] = id[dueno]
        marca1["@e[type=minecraft:block_display,tag=we_nuevo]"] = marca1[dueno]

        tag @e[type=minecraft:block_display,tag=we_nuevo] remove we_nuevo

    kill @s

function ~/rayo:
    unless block ~ ~ ~ #minecraft:air:
        return run execute summon minecraft:marker run function ./cargar_coordenadas
        #return run execute summon minecraft:marker run function worldedit:raycast/clic/ponerbloque with storage worldedit:data

    pasos["@s"] -= 1
    if score @s we.we_pasos matches 1.. positioned ^ ^ ^0.1:
        function worldedit:raycast/clic/rayo

function ./rayo_pincel:
    unless block ~ ~ ~ #minecraft:air:
        return run positioned ^ ^ ^-0.1 function ./preparar_pintar_bloque

    pasos["@s"] -= 1
    if score @s we.we_pasos matches 1.. positioned ^ ^ ^0.1:
        function ./rayo_pincel 

function ./preparar_pintar_bloque:
    summon minecraft:marker ~ ~ ~ {Tags:["pincel_marker"]}
    as @e[type=minecraft:marker, tag=pincel_marker, limit=1]:
        store result score @a[tag=we_caster,limit=1] we.we_pincel_x run data get entity @s Pos[0] 1
        store result score @a[tag=we_caster,limit=1] we.we_pincel_y run data get entity @s Pos[1] 1
        store result score @a[tag=we_caster,limit=1] we.we_pincel_z run data get entity @s Pos[2] 1

    pincel_min_x["@s"] -= (tamano_pincel["@s"] - 1)
    pincel_min_y["@s"] -= (tamano_pincel["@s"] - 1)
    pincel_min_z["@s"] -= (tamano_pincel["@s"] - 1)

    storage.pincel_x = pincel_min_x["@s"]
    storage.pincel_y = pincel_min_y["@s"]
    storage.pincel_z = pincel_min_z["@s"]
    storage.tamano_pincel = (tamano_pincel["@s"] - 1)

    kill @e[type=minecraft:marker, tag=pincel_marker]

    return run function ./pintar_bloque with storage worldedit:data

function ./pintar_bloque:
    $fill $(pincel_x) $(pincel_y) $(pincel_z) ~$(tamano_pincel) ~$(tamano_pincel) ~$(tamano_pincel) $(bloque)

if items entity @s weapon.mainhand *[minecraft:custom_data~{selector:1b}] anchored eyes positioned ^ ^ ^:
    pasos["@s"] = 200
    tag @s add we_caster
    function ~/rayo
    tag @s remove we_caster

if items entity @s weapon.mainhand *[minecraft:custom_data~{pincel:1b}] anchored eyes positioned ^ ^ ^:
    pasos["@s"] = 500
    tag @s add we_caster
    function ./rayo_pincel
    tag @s remove we_caster

if items entity @s weapon.mainhand *[minecraft:custom_data~{rellenador:1b}]:
    tellraw @s [{text:"¿Cómo quieres rellenar?\n",color:"yellow"},{text:"[Normal] ",color:"green",click_event:{action:"run_command",command:"/trigger we.we_modo set 1"}}, {text:"[Hollow] ",color:"gray",click_event:{action:"run_command",command:"/trigger we.we_modo set 2"}}, {text:"[Outline] ",color:"red",click_event:{action:"run_command",command:"/trigger we.we_modo set 3"}}, {text:"[Keep] ",color:"white",click_event:{action:"run_command",command:"/trigger we.we_modo set 4"}}]

if items entity @s weapon.mainhand *[minecraft:custom_data~{deshacer:1b}]:
    unless score @s we.we_tamano_x matches -2147483648..:
        return run tellraw @s {text:"No hay nada que deshacer",color:"red"}

    function ./preparar_restaurar

    