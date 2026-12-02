-- build.bresilla.com builds every push to main (releases land there) and pins it in the bresilla cache.
local muros = require("muros")

muros.trigger = { mode = "push", branches = { "main" }, manual = true }
muros.cache = {
    default = "bresilla",
    pin = true,
    pin_name = "{name}-{system}",
    no_pin = { "default" },
}

muros.recipe { name = "release", attribute = "packages" }
