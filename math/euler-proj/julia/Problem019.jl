### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 9d3569a4-c749-11f1-94d2-fbf6a0e6159c
using Dates

# ╔═╡ 1e43157a-d781-4976-9bd3-91fd631ab252
Date(1901, 1, 1):Month(1):Date(2000, 12, 1) |> x -> filter(d -> dayname(d) == "Sunday", x) |> length

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
Dates = "ade2ca70-3891-5945-98fb-dc099432e06a"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.1"
manifest_format = "2.1"
project_hash = "9d0bc6114b8a5f6bc2b9eb24a035f1c2ec2bf96d"

[[deps.Dates]]
deps = ["Printf"]
uuid = "ade2ca70-3891-5945-98fb-dc099432e06a"
version = "1.11.0"

[[deps.Printf]]
deps = ["Unicode"]
uuid = "de0858da-6303-5e67-8744-51eddeeeb8d7"
version = "1.11.0"

[[deps.Unicode]]
uuid = "4ec0a83e-493e-50e2-b9ac-8f72acf5a8f5"
version = "1.11.0"
"""

# ╔═╡ Cell order:
# ╠═9d3569a4-c749-11f1-94d2-fbf6a0e6159c
# ╠═1e43157a-d781-4976-9bd3-91fd631ab252
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
