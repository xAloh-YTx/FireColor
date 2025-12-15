 -- Script: Payback² | The Battle Sandbox
-- Version: 2.106.16
-- Launcher: GameGuardian
-- Autor: @AlohYT
-- Have Fun, Your Choice ;)





-- Main Code --
gg.setVisible(false)
local Game = gg.getTargetInfo()
local DATA = Game.x64
and { 
	true,
   "x64",
   "4767271312870604800",
   32,
   { 0x40, 0x44, 0x1E0, 0x1E4 }
}
or {
	false,
    "x32",
    "hC00AB8EE4A1AB0EE090A20EE021A00EE01BA61EE68BAF4EE",
    1,
    { 0x140, 0x14C, 0x7388, 0x738C }
}



-- Main Logic --
gg.clearResults()
gg.setRanges(0x4000) -- Xa
gg.searchNumber(DATA[3], DATA[4])
local addr = gg.getResults(1)
if #addr == 0 then
gg.alert("Main Value Not Found!")
os.exit()
end
addr = addr[1].address -- Saving the "key" value.
gg.clearResults()


-- Colores --
local Obj = {
{ { "0A3E0000h", "3E410000h" }, "Ciruela" },
{ { "3F000000h", "3F400000h" }, "Rosa Claro" },
{ { "3E640000h", "3F0A0000h" }, "Rosa" },
{ { "00000000h", "3F800000h" }, "Rosa Puro" },
{ { "0A000000h", "0A000000h" }, "Rojo Puro" },
{ { "3E640000h", "3E3F0000h" }, "Rojo" },
{ { "3E640000h", "3E0A0000h" }, "Rojo Vivo" },
{ { "3E000000h", "00640000h" }, "Rojo / Naranja" },
{ { "3F000000h", "0A000000h" }, "Naranja" },
{ { "3F640000h", "0A000000h" }, "Amarillo" },
{ { "3F800000h", "3AB80000h" }, "Amarillo Puro" },
{ { "3F3E0000h", "3E640000h" }, "Oro" },
{ { "64000000h", "0A000000h" }, "Verde Lima" },
{ { "64000000h", "3F000000h" }, "Verde Fuerte" },
{ { "43480000h", "3F800000h" }, "Verde Vivo" },
{ { "64000000h", "40000000h" }, "Esmeralda" },
{ { "40410000h", "40000000h" }, "Turquesa" },
{ { "40640000h", "40640000h" }, "Cian" },
{ { "41000000h", "461C0000h" }, "Azul Cielo" },
{ { "40000000h", "41640000h" }, "Azul" },
{ { "3F640000h", "41640000h" }, "Azul / Morado" },
{ { "3F800000h", "40000000h" }, "Lavanda" },
{ { "3F0A0000h", "41640000h" }, "Morado" },
{ { "3ECC0000h", "43480000h" }, "Morado Marcado" },
{ { "3E000000h", "40000000h" }, "Magenta" },
{ { "3F3F0000h", "3F3F0000h" }, "???" },
{ { "3F0A0000h", "3F0A0000h" }, "Salmon" },
{ { "3F800000h", "3F800000h" }, "Blanco" },
{ { "FF640000h", "80FF0000h" }, "Invisible" },
{ { "FFFF0000h", "3E400000h" }, "Negro (Rojo)" },
{ { "FFFF0000h", "3F400000h" }, "Negro (Ciruela)" },
{ { "FFFF0000h", "40400000h" }, "Negro (Magenta)" },
{ { "FFFF0000h", "40410000h" }, "Negro (Morado)" },
}

local UI, Color1, Color2 = {}, {}, {}
for i, v in ipairs(Obj) do
table.insert(UI, v[2])
table.insert(Color1, v[1][1])
table.insert(Color2, v[1][2])
end

local Edit = {}
for i, v in ipairs(UI) do
if DATA[1] then
table.insert(Edit, { Color1[i], Color2[i], Color1[i], Color2[i] })
else
table.insert(Edit, { Color1[i], Color2[i], Color2[i], Color1[i] })
end
end


gg.setVisible(false)
gg.toast"Toca el Icono de GG"
local choose
function Home()
choose = choose
local menu = gg.choice(
	UI,
	choose or 0,
	"Script By: @AlohYT | Fuego de Colores [ " .. DATA[2] .. " ]"
)
if menu == nil then
gg.toast"Cancelado"
else
choose = menu
local offsets = DATA[5]
local main = {}
for i, v in ipairs(offsets) do
table.insert(main, {
	address = addr + v,
	flags = 4,
	value = Edit[menu][i]
})
end
gg.setValues(main)
gg.toast(UI[menu] .. " :D")
end
end

repeat
if gg.isVisible(true) then
gg.setVisible(false)
Home()
end
until 【AlohYT】