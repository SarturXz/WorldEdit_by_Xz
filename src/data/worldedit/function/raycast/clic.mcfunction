from worldedit:scoreboards import pasos, agachado, id, x1, y1, z1, x2, y2, z2
from worldedit:data import storage, player
from worldedit:mensaje import mensaje_seleccion

dueno = "@a[tag=we_caster, limit=1]"

function ./preparar_llenado:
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

    function worldedit:raycast/clic/rellenar with storage worldedit:data

function ~/rellenar:
    $fill $(x1) $(y1) $(z1) $(x2) $(y2) $(z2) $(bloque)

function ./cargar_coordenadas:
    if score @a[tag=we_caster, limit=1] we.we_agachado matches 1..:
        x2[dueno] = player.Pos[0]
        y2[dueno] = player.Pos[1]
        z2[dueno] = player.Pos[2]
        
        tellraw @a[tag=we_caster,limit=1] {text:"[Bloque 2 seleccionado]",bold:true,italic:true,color:"gold",hover_event:{action:"show_text",value:[{text:"X: ",bold:true,color:"yellow"}, {score:{name:"@a[tag=we_caster,limit=1]",objective:"we.we_x2"},bold:true,color:"yellow"}, {text:" Y: ",bold:true,color:"yellow"}, {score:{name:"@a[tag=we_caster,limit=1]",objective:"we.we_y2"},bold:true,color:"yellow"}, {text:" Z: ",bold:true,color:"yellow"}, {score:{name:"@a[tag=we_caster,limit=1]",objective:"we.we_z2"},bold:true,color:"yellow"}]}}
        
        as @e[type=minecraft:block_display,tag=we_p2]:
            if score @s we.we_id = @a[tag=we_caster,limit=1] we.we_id:
                kill @s

        execute align xyz run summon minecraft:block_display ~ ~ ~ {Tags:["we_p2", "we_marca", "we_nuevo"],block_state:"minecraft:orange_stained_glass", Glowing:1b,transformation:{translation:[-0.01f,-0.01f,-0.01f],scale:[1.02f,1.02f,1.02f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}, brightness:{sky:15,block:15}}

        id["@e[type=minecraft:block_display,tag=we_nuevo]"] = id[dueno]
        tag @e[type=minecraft:block_display,tag=we_nuevo] remove we_nuevo


    if score @a[tag=we_caster, limit=1] we.we_agachado matches 0:
        x1[dueno] = player.Pos[0]
        y1[dueno] = player.Pos[1]
        z1[dueno] = player.Pos[2]
        
        tellraw @a[tag=we_caster,limit=1] {text:"[Bloque 1 seleccionado]",bold:true,italic:true,color:"aqua",hover_event:{action:"show_text",value:[{text:"X: ",bold:true,color:"yellow"}, {score:{name:"@a[tag=we_caster,limit=1]",objective:"we.we_x1"},bold:true,color:"yellow"}, {text:" Y: ",bold:true,color:"yellow"}, {score:{name:"@a[tag=we_caster,limit=1]",objective:"we.we_y1"},bold:true,color:"yellow"}, {text:" Z: ",bold:true,color:"yellow"}, {score:{name:"@a[tag=we_caster,limit=1]",objective:"we.we_z1"},bold:true,color:"yellow"}]}}
        
        as @e[type=minecraft:block_display,tag=we_p1]:
            if score @s we.we_id = @a[tag=we_caster,limit=1] we.we_id:
                kill @s
                
        execute align xyz run summon minecraft:block_display ~ ~ ~ {Tags:["we_p1", "we_marca", "we_nuevo"],block_state:"minecraft:light_blue_stained_glass", Glowing:1b, transformation:{translation:[-0.01f,-0.01f,-0.01f],scale:[1.02f,1.02f,1.02f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}, brightness:{sky:15,block:15}}
        
        id["@e[type=minecraft:block_display,tag=we_nuevo]"] = id[dueno]
        tag @e[type=minecraft:block_display,tag=we_nuevo] remove we_nuevo

    kill @s

function ~/rayo:
    unless block ~ ~ ~ #minecraft:air:
        return run execute summon minecraft:marker run function ./cargar_coordenadas
        #return run execute summon minecraft:marker run function worldedit:raycast/clic/ponerbloque with storage worldedit:data

    pasos["@s"] -= 1
    if score @s we.we_pasos matches 1.. positioned ^ ^ ^0.1:
        function worldedit:raycast/clic/rayo

pasos["@s"] = 200
if items entity @s weapon.mainhand *[minecraft:custom_data~{selector:1b}] anchored eyes positioned ^ ^ ^:
    tag @s add we_caster
    function ~/rayo
    tag @s remove we_caster

if items entity @s weapon.mainhand *[minecraft:custom_data~{rellenador:1b}]:
    storage.bloque = player.equipment.offhand.id

    unless items entity @s weapon.offhand *:
        storage.bloque = "minecraft:air"

    function ./preparar_llenado


    