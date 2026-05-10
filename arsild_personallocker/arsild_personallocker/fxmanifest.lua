fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'Arsild Development'
description 'Personal Locker System (Character Based)'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

server_scripts {
server_script 'module_helper.lua'
    '@oxmysql/lib/MySQL.lua',
    'server.lua'
}

client_scripts {
    'client.lua'
}
