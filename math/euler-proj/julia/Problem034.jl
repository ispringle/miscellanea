### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 25dcbb08-c7ed-11f1-bd10-5fbbc63ca08a
function solve()
	nums = []
	minlimit = 100
	maxlimit = factorial(9) * 7
	for n in minlimit:maxlimit
		if sum([factorial(d) for d in digits(n)]) == n
			append!(nums, n)
		end
	end
	return nums
end

# ╔═╡ b6015b81-c308-4045-b5d1-f81230e0b930
solve() |> sum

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
# ╠═25dcbb08-c7ed-11f1-bd10-5fbbc63ca08a
# ╠═b6015b81-c308-4045-b5d1-f81230e0b930
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
