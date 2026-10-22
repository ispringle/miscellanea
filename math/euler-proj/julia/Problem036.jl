### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ ea53c79f-41aa-4fd4-8090-8c681b1d2eff
function palindromep(n)
	test = (x, base=10) -> digits(n, base=base) == digits(n, base=base) |> reverse
	return test(n) && test(n, 2)
end

# ╔═╡ 184cd74e-c7f6-11f1-865d-fdbc8b500dbf
function solve()
	palindromes = []
	for n in 1:999_999
		if palindromep(n)
			append!(palindromes, n)
		end
	end
	return palindromes |> sum
end

# ╔═╡ 7a8a12b1-6d2e-45c5-980d-1e6f8cf52749
solve()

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
# ╠═ea53c79f-41aa-4fd4-8090-8c681b1d2eff
# ╠═184cd74e-c7f6-11f1-865d-fdbc8b500dbf
# ╠═7a8a12b1-6d2e-45c5-980d-1e6f8cf52749
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
