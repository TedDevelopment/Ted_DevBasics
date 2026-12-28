fx_version 'cerulean'
game 'gta5'
lua54 'yes'
version '1.2.0'
author 'TedDev'
description 'Configurable gameplay and server utility features'

shared_scripts {
    '@ox_lib/init.lua',
    'shared/functions.lua'
}

client_scripts {
    'client/lib/*.lua',
    'client/features/*.lua'
}

server_scripts {
    'server/*.lua'
}

files {
    'meta/weapons.meta'
}

data_file 'WEAPONINFO_FILE_PATCH' 'meta/weapons.meta'
