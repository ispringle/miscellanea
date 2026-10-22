### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 3eaf64d6-c73a-11f1-a06b-8181be0f0998
using Primes

# ╔═╡ ed57acb6-ae55-47f2-91ed-fccb6e37de67
count_divisors(n) = factor(n) |> values |> exps -> map(e -> e + 1, exps) |> prod

# ╔═╡ 6fcc4f91-b473-433e-97c3-aeacb94a3802
function solve(target = 500)
    for n in 1:typemax(Int)
        divs_l = (n % 2 == 0) ? count_divisors(n ÷ 2) : count_divisors(n)
        divs_r = ((n + 1) % 2 == 0) ? count_divisors((n + 1) ÷ 2) : count_divisors(n + 1)
        
        if divs_l * divs_r > target
            return n * (n + 1) ÷ 2
        end
    end
end

# ╔═╡ b943bae5-a644-4dec-b054-6850f2b9c31e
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
# ╠═3eaf64d6-c73a-11f1-a06b-8181be0f0998
# ╠═ed57acb6-ae55-47f2-91ed-fccb6e37de67
# ╠═6fcc4f91-b473-433e-97c3-aeacb94a3802
# ╠═b943bae5-a644-4dec-b054-6850f2b9c31e
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
