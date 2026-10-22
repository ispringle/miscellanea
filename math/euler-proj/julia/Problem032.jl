### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ e286675a-1aa6-4e89-bf90-1f324b03dfd9
function valid(multiplicand, multiplier)
	product = multiplicand * multiplier
	if product < 1234 || product > 9876
		return false
	end
	alldigits = [d for n in [multiplicand, multiplier, product] for d in digits(n)]
	return alldigits |> unique |> length == 9 && !(0 in alldigits)
end

# ╔═╡ 961100e4-c7e5-11f1-bb3f-25f0cd73c8d9
function solve()
	nums = Set()
	for a in 1:9
		for b in 1234:9876
			if valid(a, b)
				push!(nums, a * b)
			end
		end
	end
	for a in 12:98
		for b in 123:987
			if valid(a, b)
				push!(nums, a * b)
			end
		end
	end
	return nums |> sum
end

# ╔═╡ 16696f18-d6e5-4238-84c0-8f1d6e7facbc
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
# ╠═e286675a-1aa6-4e89-bf90-1f324b03dfd9
# ╠═961100e4-c7e5-11f1-bb3f-25f0cd73c8d9
# ╠═16696f18-d6e5-4238-84c0-8f1d6e7facbc
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
