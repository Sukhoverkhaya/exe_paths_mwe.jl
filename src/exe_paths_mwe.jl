module exe_paths_mwe

using RelocatableFolders

const MY_PATH = @path joinpath(pwd(), "settings/config.txt")

wait_for_key(prompt) = (print(stdout, prompt); read(stdin, 1); nothing)

function main()
    @info "pwd: $(pwd())"
    @info "my_path (made during runtime): $(joinpath(pwd(), "settings/config.txt"))"
    @info "my_path (from const): $MY_PATH"
    wait_for_key("Press any key to exit")
end

function julia_main()::Cint
    println("julia_main")
    try
        main()
    catch
        Base.invokelatest(Base.display_error, Base.catch_stack())
        return 1
    end
    return 0
end

end # module

# using .exe_paths_mwe
# exe_paths_mwe.main()
