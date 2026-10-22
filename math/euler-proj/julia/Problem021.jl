### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 35bec7b6-c74b-11f1-adc7-ab073843ed51
using Primes

# ╔═╡ 2ca610e5-797a-4ba8-9625-6fc335c12096
using Pipe

# ╔═╡ f723daab-cdb5-47c0-b690-5a5391815fc7
(; divisors) = Primes

# ╔═╡ 0b1d8715-167d-4d99-98f2-c2b1b5cbe4d2
n = 284

# ╔═╡ a9b60741-6c52-4c08-944d-335e0693a84e
d = n -> @pipe divisors(n) |> filter(x -> x != n, _) |> sum

# ╔═╡ e450b360-76ae-4c57-968f-155d3135f299
d_sieve = zeros(Int, 10000)

# ╔═╡ b5be4e1c-51c7-45cf-974b-c9bfc3c1f8a7
for i in 1:(10000 ÷ 2)
    for j in (2*i):i:10000
        d_sieve[j] += i
    end
end

# ╔═╡ 797f9d24-13da-4017-954c-6468f2ff091b
@pipe 1:10000 |> filter(a -> (b = d_sieve[a]; b > 0 && b <= 10000 && b != a && d_sieve[b] == a), _) |> sum

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
Pipe = "b98c9c47-44ae-5843-9183-064241ee97a0"
Primes = "27ebfcd6-29c5-5fa9-bf4b-fb8fc14df3ae"

[compat]
Pipe = "~1.3.0"
Primes = "~0.5.7"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.1"
manifest_format = "2.1"
project_hash = "603bc07ce8f98520799d2b884ac79cbe0d37afaa"

[[deps.IntegerMathUtils]]
git-tree-sha1 = "c72458f1962faeb003bf23cbdb75164fe6280906"
registries = "General"
uuid = "18e54dd8-cb9d-406c-a71d-865a43cbb235"
version = "0.1.4"

[[deps.Pipe]]
git-tree-sha1 = "6842804e7867b115ca9de748a0cf6b364523c16d"
registries = "General"
uuid = "b98c9c47-44ae-5843-9183-064241ee97a0"
version = "1.3.0"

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
# ╠═35bec7b6-c74b-11f1-adc7-ab073843ed51
# ╠═2ca610e5-797a-4ba8-9625-6fc335c12096
# ╠═f723daab-cdb5-47c0-b690-5a5391815fc7
# ╠═0b1d8715-167d-4d99-98f2-c2b1b5cbe4d2
# ╠═a9b60741-6c52-4c08-944d-335e0693a84e
# ╠═e450b360-76ae-4c57-968f-155d3135f299
# ╠═b5be4e1c-51c7-45cf-974b-c9bfc3c1f8a7
# ╠═797f9d24-13da-4017-954c-6468f2ff091b
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
