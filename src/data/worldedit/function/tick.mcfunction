from worldedit:scoreboards import clic, agachado, id

as @a at @s:
    unless score @s we.we_id matches 1..:
        id["#contador"] += 1
        id["@s"] = id["#contador"]

    if score @s we.we_clic matches 1..:
        function worldedit:raycast/clic
        clic["@s"] = 0
    
    agachado["@s"] = 0

as @e[type=minecraft:block_display,tag=we_marca]:
    data modify entity @s view_range set value 0f

if items entity @a weapon.mainhand *[minecraft:custom_data~{we_tool:1b}]:
    as @e[type=minecraft:block_display,tag=we_marca]:
        data modify entity @s view_range set value 1f
    
