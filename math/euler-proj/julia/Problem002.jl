### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 3003fbad-f10a-446f-807f-c9f8cdba18e3
evenfibs = Iterators.accumulate(((a, b), _) -> (b, 4b + a), Iterators.repeated(nothing); init = (big(2), big(0))) |>
           s -> Iterators.map(first, s)

# ╔═╡ a0161d50-244f-4367-87bf-b8f8a4f2c577

Iterators.takewhile(<(4000000), evenfibs) |> collect |> sum

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.1"
manifest_format = "2.1"
project_hash = "71853c6197a6a7f222db0f1978c7cb232b87c5ee"

[deps]
"""

# ╔═╡ Cell order:
# ╠═3003fbad-f10a-446f-807f-c9f8cdba18e3
# ╠═a0161d50-244f-4367-87bf-b8f8a4f2c577
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
