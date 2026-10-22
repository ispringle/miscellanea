### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ bca59208-c7f7-11f1-85ca-a3a404896877
using Primes

# ╔═╡ d4b8b5f1-f98c-4add-85a5-d9ef0aa9fa1b
function truncableprimep(n, l=n)
	if n <= 9
		return Primes.isprime(n) && Primes.isprime(l)
	end
	if Primes.isprime(n ÷ 10) && Primes.isprime(l)
		return truncableprimep(n ÷ 10, l%10^trunc(Int, log10(l)))
	end
	return false
end

# ╔═╡ 59632cfc-b249-4b5a-9897-912f2ed804cd
[d for d in primes(10,999_999) if truncableprimep(d)] |> sum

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
# ╠═bca59208-c7f7-11f1-85ca-a3a404896877
# ╠═d4b8b5f1-f98c-4add-85a5-d9ef0aa9fa1b
# ╠═59632cfc-b249-4b5a-9897-912f2ed804cd
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
