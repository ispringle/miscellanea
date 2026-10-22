### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 971f83c4-c7f5-11f1-98ef-911177abb66c
using Primes

# ╔═╡ cf0d4db0-3784-4b8a-854b-427122ca0cb5
function get_rotations(num)
    d = digits(num)
    rotations = Int[num]
    
    for _ in 1:(length(d) - 1)
        d = circshift(d, -1)
        push!(rotations, evalpoly(10, d))
    end
    
    return unique(rotations)
end

# ╔═╡ fd9622fe-6cf7-4369-9aca-a1fef1b6ec31
function solve()
    circular_prime_count = 13
    seen = Set([2, 3, 5, 7, 11, 13, 17, 31, 37, 71, 73, 79, 97])

    for p in primes(100, 999999)
        if p in seen
            continue
        end

        rotations = get_rotations(p)
        union!(seen, rotations)

        if all(isprime, rotations)
            circular_prime_count += length(rotations)
        end
    end

    return circular_prime_count
end

# ╔═╡ 03af449c-e657-4e34-847e-00c1e3478cd9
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
# ╠═971f83c4-c7f5-11f1-98ef-911177abb66c
# ╠═cf0d4db0-3784-4b8a-854b-427122ca0cb5
# ╠═fd9622fe-6cf7-4369-9aca-a1fef1b6ec31
# ╠═03af449c-e657-4e34-847e-00c1e3478cd9
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
