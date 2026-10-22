### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ f0b47f0e-c755-11f1-bdf0-75f89d850330
using Combinatorics

# ╔═╡ 178bef39-e842-4f6c-87d5-92a9265a08d6
digits = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9];

# ╔═╡ 30384396-56bd-4478-8edb-e5d9e48fe4ca
Iterators.nth(permutations(digits), 1_000_000) |> join

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
Combinatorics = "861a8166-3701-5b0c-9a16-15d98fcdc6aa"

[compat]
Combinatorics = "~1.1.0"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.1"
manifest_format = "2.1"
project_hash = "3915d80d02a14b7a99def82336d52d4d4ce2a10f"

[[deps.Combinatorics]]
git-tree-sha1 = "c761b00e7755700f9cdf5b02039939d1359330e1"
registries = "General"
uuid = "861a8166-3701-5b0c-9a16-15d98fcdc6aa"
version = "1.1.0"

[registries.General]
url = "https://github.com/JuliaRegistries/General.git"
uuid = "23338594-aafe-5451-b93e-139f81909106"
"""

# ╔═╡ Cell order:
# ╠═f0b47f0e-c755-11f1-bdf0-75f89d850330
# ╠═178bef39-e842-4f6c-87d5-92a9265a08d6
# ╠═30384396-56bd-4478-8edb-e5d9e48fe4ca
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
