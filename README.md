# Pluto notebook bundles

This repository wraps Pluto notebooks and related packages for easy usage.

The use case:
1. I have a project that does not depends on Pluto
2. I want to prototype for this package using Pluto
3. The prototype I'm building depends on exsisting code in the project
4. I don't want to add Pluto and related packages to the project's dependencies (because they aren't)

The idea:
- Pluto (and dependencies) live in the shared `@pluto` environment.
- Bootstrap code are injected into startup scripts of notebooks.

The wrapper looks something like this:

```julia
const workspace_custom_startup_expr = """
using Pkg
Pkg.activate("pluto", shared=true)
using PlutoUI
using PlutoLinks
"""
Pluto.run(; workspace_custom_startup_expr)
```

## Installation

### Using Julia 1.12 app feature

For installation, inside julia REPL:
```julia
]app add (this repository)
```
this will install `pluto-notebook` executable.

Then, install bootstrap packages:
```julia
using Pkg
Pkg.activate("pluto", shared=true)
Pkg.add("Pluto")
Pkg.add("PlutoUI")
Pkg.add("PlutoLinks")
```

### Using JuliaC

If you are using JuliaC:
```bash
make install
# OR
PREFIX=$HOME/.local/bin make install
```

## Usage

Run `pluto-notebook` to start a Pluto server. Inside the notebook, one can activate the project.
As usuall, this will disable Pluto's built in package management, and the packages from the project will be used.

However, with the injected bootstrap code, one can load custom packages like this:
```julia
using ..PlutoUI
using ..PlutoLinks
```

