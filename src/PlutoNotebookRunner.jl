module PlutoNotebookRunner

using Pluto

const workspace_custom_startup_expr = raw"""
using Pkg
Pkg.activate("pluto", shared=true)

for (_, pkgspec) in Pkg.dependencies()
    if pkgspec.is_direct_dep
        name = pkgspec.name
        @info "Loading package: $name"
        @eval using $(Symbol(name))
    end
end
@info "Done!"
"""

function run_pluto()::Cint
    try
        Pluto.run(; workspace_custom_startup_expr)
        return 0
    catch e
        print(Core.stderr, "Error launching Pluto: $e\n")
        return 1
    end
end

function show_usage(io::IO = stdout)::Cint
    println(io, "Usage: pluto-notebook [action]")
    println(io, "Actions:")
    println(io, "\trun: Launch Pluto notebook server")
    println(io, "\thelp: Show this message")
    return 0
end

function (@main)(ARGS::Vector{String})::Cint
    if isempty(ARGS)
        return run_pluto()
    end
    action = ARGS[1]
    if action == "run"
        return run_pluto()
    elseif action == "help"
        return show_usage(stdout)
    else
        show_usage(stderr)
        return 1
    end
end

end # module PlutoNotebookRuner
