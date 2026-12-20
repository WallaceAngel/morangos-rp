fx_version 'cerulean'
game 'gta5'

author 'KokeroO - Discord:Kokero#3996'

dependencies {
	'vrp',
}

ui_page 'html/ui.html'

files {
	'html/ui.html',
	'html/ui.css',
	'html/ui.js',
	'html/images/*.png'
}

client_script {
	"@vrp/lib/utils.lua",
	"client.lua"
}

server_scripts{ 
	"@vrp/lib/utils.lua",
	"server.lua"
}
