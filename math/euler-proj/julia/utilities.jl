### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ ff3533cc-c724-11f1-be8e-c3be588a3a74
multiples_of(x) = range -> filter(n -> n % x ==0, range)

# ╔═╡ 4f2db409-e3d5-477c-8d61-91d62415afcc
fib(n::T) where T<:Integer = (promote_type(T, Int)[1 1; 1 0]^n)[1, 2]

# ╔═╡ 7eb755ce-df6a-4669-ac0d-8bdd6907bc18
fibs = Iterators.accumulate(((a, b), _) -> (b, a + b), Iterators.repeated(nothing); init = (big(1), big(0))) |>
       s -> Iterators.map(first, s)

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
# ╠═ff3533cc-c724-11f1-be8e-c3be588a3a74
# ╠═4f2db409-e3d5-477c-8d61-91d62415afcc
# ╠═7eb755ce-df6a-4669-ac0d-8bdd6907bc18
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
