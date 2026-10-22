### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 68c0ffa8-0807-461c-905c-5c1f618d9618
using Pipe

# ╔═╡ c20e27d1-f7b0-49ea-bee6-9cefb6c32ad1
raw_input = """
75
95 64
17 47 82
18 35 87 10
20 04 82 47 65
19 01 23 75 03 34
88 02 77 73 07 63 67
99 65 04 28 06 16 70 92
41 41 26 56 83 40 80 70 33
41 48 72 33 47 32 37 16 94 29
53 71 44 65 25 43 91 52 97 51 14
70 11 33 28 77 73 17 78 39 68 17 57
91 71 52 38 17 14 91 43 58 50 27 29 48
63 66 04 68 89 53 67 30 73 16 69 87 40 31
04 62 98 27 23 09 70 98 73 93 38 53 60 04 23
"""

# ╔═╡ 172d692c-cd9e-4f10-a5ec-4e6fefa56ae3
triangle = @pipe IOBuffer(raw_input) |> readlines |> map(row -> parse.(Int, split(row)), _)

# ╔═╡ e0ef9eac-c747-11f1-99a1-21fb26528ea2
for row in length(triangle)-1:-1:1
    triangle[row] .+= max.(triangle[row+1][1:end-1], triangle[row+1][2:end])
end

# ╔═╡ f6de0999-2daf-401b-8c27-7e837efd8fa7
triangle[1][1] 

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
Pipe = "b98c9c47-44ae-5843-9183-064241ee97a0"

[compat]
Pipe = "~1.3.0"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.1"
manifest_format = "2.1"
project_hash = "cfda3f7f00536de0da91cddb3cfef0aa06f7e2b2"

[[deps.Pipe]]
git-tree-sha1 = "6842804e7867b115ca9de748a0cf6b364523c16d"
registries = "General"
uuid = "b98c9c47-44ae-5843-9183-064241ee97a0"
version = "1.3.0"

[registries.General]
url = "https://github.com/JuliaRegistries/General.git"
uuid = "23338594-aafe-5451-b93e-139f81909106"
"""

# ╔═╡ Cell order:
# ╠═68c0ffa8-0807-461c-905c-5c1f618d9618
# ╠═c20e27d1-f7b0-49ea-bee6-9cefb6c32ad1
# ╠═172d692c-cd9e-4f10-a5ec-4e6fefa56ae3
# ╠═e0ef9eac-c747-11f1-99a1-21fb26528ea2
# ╠═f6de0999-2daf-401b-8c27-7e837efd8fa7
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
