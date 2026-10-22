### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ b2d83d80-4453-412d-bb22-58d14884b5dc
const CACHE = Dict{Int, Int}(1 => 1)

# ╔═╡ 70418bce-c743-11f1-830a-7d9ac014a36c
collatz = n -> n % 2 == 0 ? n ÷ 2 : 3 * n + 1

# ╔═╡ b011bde1-8ff2-45a7-9c39-d32eecee8291
chain_length = n -> get!(CACHE, n) do
	1 + chain_length((collatz(n)))
end

# ╔═╡ c5745a7f-64bc-4851-99ad-19ff9e8b718c
(1:999_999) |> x -> argmax(chain_length, x)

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
# ╠═b2d83d80-4453-412d-bb22-58d14884b5dc
# ╠═70418bce-c743-11f1-830a-7d9ac014a36c
# ╠═b011bde1-8ff2-45a7-9c39-d32eecee8291
# ╠═c5745a7f-64bc-4851-99ad-19ff9e8b718c
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
