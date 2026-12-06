using DocumenterMermaid
using Documenter
using Test

makedocs(sitename = "DocumenterMermaid Test")

@testset "DocumenterMermaid.jl" begin
    index_html_file = joinpath(@__DIR__, "build", "index.html")
    @test isfile(index_html_file)
    s = read(index_html_file, String)
    @test contains(s, DocumenterMermaid.MERMAID)
    # One diagram at the top level and one inside an admonition
    @test count("<div class=\"mermaid\">", s) == 2
end
