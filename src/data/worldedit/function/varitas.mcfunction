def selector():
    give @s carrot_on_a_stick[minecraft:custom_name=Selector, minecraft:item_model="worldedit:selector", minecraft:custom_data={selector:1b, we_tool:1b}, minecraft:enchantment_glint_override=false, minecraft:lore=[{text:"[Click derecho] Punto A\n[Shift+Click derecho] Punto B"}], minecraft:attribute_modifiers=[{type:"minecraft:block_interaction_range",id:"worldedit:sin_alcance",amount:-64,operation:"add_value",slot:"mainhand",display:{type:"hidden"}}]] 1

def fill():
    give @s carrot_on_a_stick[minecraft:custom_name="Rellenar/Borrar", minecraft:item_model="worldedit:fill", minecraft:custom_data={rellenador:1b, we_tool:1b}, minecraft:enchantment_glint_override=false, minecraft:lore=[{text:"[Click derecho] Rellena con el objeto que tengas en la mano izquierda, en caso de estar vacía, borrará los bloques"}], minecraft:attribute_modifiers=[{type:"minecraft:block_interaction_range",id:"worldedit:sin_alcance",amount:-64,operation:"add_value",slot:"mainhand",display:{type:"hidden"}}]] 1

selector()
fill()