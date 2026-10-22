### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ e092c582-c7d9-11f1-932a-bf0ac3e97dac
using Primes

# ╔═╡ a68b4b77-444a-47dd-81cc-90d055dac6da
function solve()
    max_n, best_product = 0, 0
    bs = primes(1000) # b must be prime because for n=0, n²+an+b = b

    for b in bs, a in -999:2:999
        n = 0
        while isprime(n^2 + a*n + b)
            n += 1
        end
        if n > max_n
            max_n, best_product = n, a * b
        end
    end
    return best_product
end

# ╔═╡ 923b191f-594e-489c-b2f3-e8c2c21f64b3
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
# ╠═e092c582-c7d9-11f1-932a-bf0ac3e97dac
# ╠═a68b4b77-444a-47dd-81cc-90d055dac6da
# ╠═923b191f-594e-489c-b2f3-e8c2c21f64b3
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
