### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 07cf1352-c7ea-11f1-8d5a-69fe99c51154
function cancelingp(numerator, denominator)
	n2, n1 = digits(numerator)
	d2, d1 = digits(denominator)
	test = (n, d) -> n != d && n != 0 && d != 0 && n/d == numerator/denominator
	return (n2 == d1 && test(n1, d2)) || (n1 == d2 && test(n2, d1))
end

# ╔═╡ b9f02a4f-f92d-4e65-bf2f-cf0c2bfabacb
prod([n//d for d in 10:99 for n in 10:(d-1) if cancelingp(n, d)] ).den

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
# ╠═07cf1352-c7ea-11f1-8d5a-69fe99c51154
# ╠═b9f02a4f-f92d-4e65-bf2f-cf0c2bfabacb
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
