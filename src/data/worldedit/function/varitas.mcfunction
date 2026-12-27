def selector():
    give @s carrot_on_a_stick[minecraft:custom_name=Selector, minecraft:item_model="worldedit:selector", minecraft:custom_data={selector:1b, we_tool:1b}, minecraft:enchantment_glint_override=false, minecraft:lore=[{text:"[Click derecho] Punto A"},{text:"[Shift+Click derecho] Punto B"}], minecraft:attribute_modifiers=[{type:"minecraft:block_interaction_range",id:"worldedit:sin_alcance",amount:-64,operation:"add_value",slot:"mainhand",display:{type:"hidden"}}]] 1

def fill():
    give @s carrot_on_a_stick[minecraft:custom_name="Rellenar/Borrar", minecraft:item_model="worldedit:fill", minecraft:custom_data={rellenador:1b, we_tool:1b}, minecraft:enchantment_glint_override=false, minecraft:lore=[{text:"[Click derecho] Rellena con el objeto que tengas en la mano izquierda."}, {text:"Área máxima de 64x64"}], minecraft:attribute_modifiers=[{type:"minecraft:block_interaction_range",id:"worldedit:sin_alcance",amount:-64,operation:"add_value",slot:"mainhand",display:{type:"hidden"}}]] 1

def deshacer():
    give @s carrot_on_a_stick[minecraft:custom_name="Deshacer", minecraft:custom_data={deshacer:1b, we_tool:1b}, minecraft:item_model="worldedit:deshacer", minecraft:enchantment_glint_override=false, minecraft:lore=[{text:"[Click derecho] Restaurará lo que había antes de usar el rellenar."}], minecraft:attribute_modifiers=[{type:"minecraft:block_interaction_range",id:"worldedit:sin_alcance",amount:-64,operation:"add_value",slot:"mainhand",display:{type:"hidden"}}]] 1

def pincel():
    give @s carrot_on_a_stick[minecraft:custom_name="Pincel", minecraft:item_model="worldedit:lapiz", minecraft:custom_data={pincel:1b, we_tool:1b}, minecraft:enchantment_glint_override=false, minecraft:lore=[{text:"[Click derecho] Pintar con el bloque en la mano izquierda."},{text:"[Shift] Estando en el suelo, cambia el tamaño del pincel (máximo 3)"}], minecraft:attribute_modifiers=[{type:"minecraft:block_interaction_range",id:"worldedit:sin_alcance",amount:-64,operation:"add_value",slot:"mainhand",display:{type:"hidden"}}]] 1

selector()
fill()
deshacer()
pincel()

#No sé que hice pero hice mrd todo
