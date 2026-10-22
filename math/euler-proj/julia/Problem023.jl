### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ f57a3208-c754-11f1-ae82-11d39a9bd586
const LIMIT = 28123

# ╔═╡ 8b76695f-a9bd-4f7d-9d7b-e3c19269248d
div_sums = zeros(Int, LIMIT)

# ╔═╡ faba9cea-3e01-4cc2-a19e-b1493a088fe0
for i in 1:(LIMIT ÷ 2)
    for j in (2*i):i:LIMIT
        div_sums[j] += i
    end
end

# ╔═╡ 074a4779-6ad6-40ba-8d4b-b4bdad58012e
abundants = [i for i in 1:LIMIT if div_sums[i] > i]

# ╔═╡ 32c236b5-b0ea-4448-abec-25e88f5de0cb
is_abundant = zeros(Bool, LIMIT)

# ╔═╡ 5bf0db50-831b-44c3-8259-6f8f11b820b8
is_abundant[abundants] .= true

# ╔═╡ 74a2aabb-6117-4976-a21e-e808bfb73bb6
can_be_written = zeros(Bool, LIMIT)

# ╔═╡ 9da09dbf-a837-429e-9623-788eea64c06c
for a in abundants
    for b in abundants
        a + b > LIMIT && break
        can_be_written[a + b] = true
    end
end

# ╔═╡ fd1492b8-7a78-480e-947f-2be58986c0fb
sum(i for i in 1:LIMIT if !can_be_written[i])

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
# ╠═f57a3208-c754-11f1-ae82-11d39a9bd586
# ╠═8b76695f-a9bd-4f7d-9d7b-e3c19269248d
# ╠═faba9cea-3e01-4cc2-a19e-b1493a088fe0
# ╠═074a4779-6ad6-40ba-8d4b-b4bdad58012e
# ╠═32c236b5-b0ea-4448-abec-25e88f5de0cb
# ╠═5bf0db50-831b-44c3-8259-6f8f11b820b8
# ╠═74a2aabb-6117-4976-a21e-e808bfb73bb6
# ╠═9da09dbf-a837-429e-9623-788eea64c06c
# ╠═fd1492b8-7a78-480e-947f-2be58986c0fb
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
