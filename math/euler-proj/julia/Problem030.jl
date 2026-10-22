### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 0382f423-9a13-482b-b9e4-76a87e85badc
function solve()
	nums = []
	minlimit = 1000
	maxlimit = 9^5 * 6
	for x in minlimit:maxlimit
		if x == x |> digits |> x -> x.^5 |> sum
			append!(nums, x)
		end
	end
	return nums |> sum
end

# ╔═╡ 712e6ebe-1432-43b6-9fb2-aadf474dffa6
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
# ╠═0382f423-9a13-482b-b9e4-76a87e85badc
# ╠═712e6ebe-1432-43b6-9fb2-aadf474dffa6
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
