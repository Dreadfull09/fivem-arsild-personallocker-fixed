
fx_version 'cerulean'
game 'gta5'

author 'Arsild Development'
description 'Teleport System'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

server_script 'server/event_proxy.lua'
client_scripts {
    'client.lua'
}

dependencies {
    'ox_lib',
    'ox_target'
}
