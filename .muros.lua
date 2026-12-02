-- build.bresilla.com builds each release tag (v1.2.3 or 1.2.3) and pins it in the bresilla cache.
local muros = require("muros")

muros.trigger = { mode = "tag", branches = { "main" }, tags = { "v*", "[0-9]*" }, manual = true }
muros.cache = {
    default = "bresilla",
    pin = true,
    pin_name = "{name}-{system}",
    no_pin = { "default" },
}

muros.recipe { name = "release", attribute = "packages" }
