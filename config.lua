table.insert(larch.pacman_config.syncdbs, { name = "core" })
table.insert(larch.pacman_config.syncdbs, { name = "extra" })
-- table.insert(larch.pacman_config.syncdbs, { name = "multilib" })

larch.pacman.packages["base"] = {}
larch.pacman.packages["linux"] = {}

larch.pacman.resolver.preference["initramfs"] = "mkinitcpio"
larch.pacman.resolver.preference["libz.so"] = { { version = "1-64", preference = "zlib" }, { version = "1-32", preference = "lib32-zlib" } }
larch.pacman.resolver.preference["libxtables.so"] = "iptables"
