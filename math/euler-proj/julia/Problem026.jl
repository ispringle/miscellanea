### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 6ba327e0-c758-11f1-ba6a-099463547939
using Primes

# ╔═╡ d0700f39-57e0-45ea-9e1a-46e0b042ecc1
function solve(limit::Int = 1000)
    plist = primes(2, limit - 1)
    for i in length(plist):-1:1
        p = plist[i]        
        if p == 2 || p == 5
            continue
        end
        
        len = 1
        rem = 10 % p
        while rem != 1
            rem = (rem * 10) % p
            len += 1
        end

        if len == p - 1
            return p
        end
    end
    return 0
end

# ╔═╡ 86a9a2c6-e2ae-4e3b-a4b1-c07fe902b9dc
solve()

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
Primes = "27ebfcd6-29c5-5fa9-bf4b-fb8fc14df3ae"

[compat]
Primes = "~0.5.7"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.1"
manifest_format = "2.1"
project_hash = "5cfa1418f1e5422dcaaab16d0d33e34647e491de"

[[deps.IntegerMathUtils]]
git-tree-sha1 = "c72458f1962faeb003bf23cbdb75164fe6280906"
registries = "General"
uuid = "18e54dd8-cb9d-406c-a71d-865a43cbb235"
version = "0.1.4"

[[deps.Primes]]
deps = ["IntegerMathUtils"]
git-tree-sha1 = "25cdd1d20cd005b52fc12cb6be3f75faaf59bb9b"
registries = "General"
uuid = "27ebfcd6-29c5-5fa9-bf4b-fb8fc14df3ae"
version = "0.5.7"

[registries.General]
url = "https://github.com/JuliaRegistries/General.git"
uuid = "23338594-aafe-5451-b93e-139f81909106"
"""

# ╔═╡ Cell order:
# ╠═6ba327e0-c758-11f1-ba6a-099463547939
# ╠═d0700f39-57e0-45ea-9e1a-46e0b042ecc1
# ╠═86a9a2c6-e2ae-4e3b-a4b1-c07fe902b9dc
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
