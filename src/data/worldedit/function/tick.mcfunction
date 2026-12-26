from worldedit:scoreboards import clic, agachado, id, destino_x, fin_x
from worldedit:data import storage, player

as @a at @s:
    unless score @s we.we_id matches 1..:
        id["#contador"] += 1
        id["@s"] = id["#contador"]

        destino_x["@s"] = id["@s"] * 64
        fin_x["@s"] = destino_x["@s"] + 63

        storage.destino_x = destino_x["@s"]
        storage.fin_x = fin_x["@s"]

        function ~/cargar_parcela with storage worldedit:data

    unless score @s we.we_pincel matches 1..:
        scoreboard players set @s we.we_pincel 1
    
    storage.bloque = player.equipment.offhand.id
    unless items entity @s weapon.offhand *:
        storage.bloque = "minecraft:air"
    
    if score @s we.we_clic matches 1..:
        function worldedit:raycast/clic
        clic["@s"] = 0
    
    if score @s we.we_agachado matches 1..:
        if entity @s[nbt={OnGround:1b}]:
            if items entity @s weapon.mainhand *[minecraft:custom_data~{pincel:1b}]:
                unless entity @s[tag=we_agachado]:
                    function ~/aumentar_tamano
        tag @s add we_agachado
    
    unless score @s we.we_agachado matches 1..:
        tag @s remove we_agachado

    agachado["@s"] = 0

    tag @s add we_yo
    execute as @e[type=minecraft:block_display,tag=we_p1] if score @s we.we_id = @a[tag=we_yo,limit=1] we.we_id unless score @s we.we_marca1 = @a[tag=we_yo,limit=1] we.we_marca1 run kill @s
    execute as @e[type=minecraft:block_display,tag=we_p2] if score @s we.we_id = @a[tag=we_yo,limit=1] we.we_id unless score @s we.we_marca2 = @a[tag=we_yo,limit=1] we.we_marca2 run kill @s
    tag @s remove we_yo

    scoreboard players enable @s we.we_modo

    if score @s we.we_modo matches 1..:
        if score @s we.we_modo matches 1:
            storage.modo = "replace"
        if score @s we.we_modo matches 2:
            storage.modo = "hollow"
        if score @s we.we_modo matches 3:
            storage.modo = "outline"
        if score @s we.we_modo matches 4:
            storage.modo = "keep"

        function worldedit:raycast/preparar_llenado

        scoreboard players set @s we.we_modo 0
    
    if items entity @s weapon.mainhand *[minecraft:custom_data~{pincel:1b}]:
        title @s actionbar [{text:"Tamaño del pincel: ",color:"gold"},{score:{name:"@s",objective:"we.we_pincel"},color:"yellow",bold:true}]
    

as @e[type=minecraft:block_display,tag=we_marca]:
    data modify entity @s view_range set value 0f

if items entity @a weapon.mainhand *[minecraft:custom_data~{we_tool:1b}]:
    as @e[type=minecraft:block_display,tag=we_marca]:
        data modify entity @s view_range set value 1f

function ~/cargar_parcela:
    $execute in worldedit:respaldo run forceload add $(destino_x) 0 $(fin_x) 63

function ~/aumentar_tamano:
    unless score @s we.we_pincel matches 3..:
        return run scoreboard players add @s we.we_pincel 1
    
    scoreboard players set @s we.we_pincel 1
    
