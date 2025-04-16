using exe_paths_mwe
using Test

@testset "exe_paths_mwe.jl" begin
    @test contains(exe_paths_mwe.MY_PATH, pwd())
end
