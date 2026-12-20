fx_version "bodacious"
game "gta5"

ui_page "web-side/index.html"
 
client_scripts {
	"@vrp/lib/utils.lua",
	"client-side/config_female.lua",
	"client-side/config_male.lua",
	"client-side/client.lua"
}

server_scripts {
	"@vrp/lib/utils.lua",
	"server-side/*"
}

files {
	"web-side/*",
	"web-side/**/*",
	"web-side/**/**/*",
	'data/mpheist3/shop_tattoo.meta',
	'data/mpheist3/mpheist3_overlays.xml',
	'data/mpheist4/shop_tattoo.meta',
	'data/mpheist4/mpheist4_overlays.xml',
	'data/mpvinewood/shop_tattoo.meta',
	'data/mpvinewood/mpvinewood_overlays.xml',
	'data/mpsecurity/shop_tattoo.meta',
	'data/mpsecurity/mpsecurity_overlays.xml'
}

data_file 'TATTOO_SHOP_DLC_FILE' 'data/mpheist3/shop_tattoo.meta'
data_file 'PED_OVERLAY_FILE' 'data/mpheist3/mpheist3_overlays.xml'
data_file 'TATTOO_SHOP_DLC_FILE' 'data/mpheist4/shop_tattoo.meta'
data_file 'PED_OVERLAY_FILE' 'data/mpheist4/mpheist4_overlays.xml'
data_file 'TATTOO_SHOP_DLC_FILE' 'data/mpvinewood/shop_tattoo.meta'
data_file 'PED_OVERLAY_FILE' 'data/mpvinewood/mpvinewood_overlays.xml'
data_file 'TATTOO_SHOP_DLC_FILE' 'data/mpsecurity/shop_tattoo.meta'
data_file 'PED_OVERLAY_FILE' 'data/mpsecurity/mpsecurity_overlays.xml'