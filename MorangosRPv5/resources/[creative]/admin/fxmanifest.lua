fx_version "cerulean"
game "gta5"

ui_page "nui/index.html"

files {
	"nui/index.html"
}
client_scripts {
	"@vrp/lib/utils.lua",
	"client-side/*"
}

server_scripts {
	"@vrp/lib/itemlist.lua",
	"@vrp/lib/utils.lua",
	"server-side/*"
}