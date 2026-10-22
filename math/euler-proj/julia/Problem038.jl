### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ e91cec5a-c7fc-11f1-b8ca-85fb15fa4926
isunique = s -> length(s) == length(unique(s))

# ╔═╡ 04faa82e-ad44-4dad-b1ec-b6ad3e7cd8f1
function pandigital(n)
	multiplier = 2
	ns = reverse(digits(n))
	while length(ns) < 9 && isunique(ns) && !(0 in ns)
		append!(ns, reverse(digits(n * multiplier)))
		multiplier += 1
	end
	if length(ns) === 9 && isunique(ns) && !(0 in ns)
		return parse(Int, join(ns))
	end
	return -1
end

# ╔═╡ fb3b3013-bfea-4525-89fd-ffe7ecb74245
[pandigital(d) for d in 9:10_000] |> maximum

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
# ╠═e91cec5a-c7fc-11f1-b8ca-85fb15fa4926
# ╠═04faa82e-ad44-4dad-b1ec-b6ad3e7cd8f1
# ╠═fb3b3013-bfea-4525-89fd-ffe7ecb74245
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
