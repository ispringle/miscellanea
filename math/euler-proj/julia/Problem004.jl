### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 7672998c-c72c-11f1-9f0e-875149d02a2b
palindromep = n -> string(n) == reverse(string(n))

# ╔═╡ ad42b4d9-88a9-4ed4-98b6-5595bdda25e9
max = 999

# ╔═╡ c74e6c7b-4a33-4617-a68b-39d53c0c4c57
function max_palindrome(max_factor)
	best = -1
	for x in max:-1:1
		if x * x <= best
			break
		end
		for y in max:-1:1
			curr = x * y
			if curr <= best
				break
			end
			if palindromep(curr)
				best = curr
			end
		end
	end
	return best
end

# ╔═╡ c5c269b3-2048-4d75-ab27-850eba0cb24f
max_palindrome(max)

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
# ╠═7672998c-c72c-11f1-9f0e-875149d02a2b
# ╠═ad42b4d9-88a9-4ed4-98b6-5595bdda25e9
# ╠═c74e6c7b-4a33-4617-a68b-39d53c0c4c57
# ╠═c5c269b3-2048-4d75-ab27-850eba0cb24f
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
