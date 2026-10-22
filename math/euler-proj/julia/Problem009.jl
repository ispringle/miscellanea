### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 1973f2a0-c734-11f1-94f6-59960cf9f62c
function find_triplet(perimeter::Int)
    if perimeter % 2 != 0
        return nothing
    end
    
    k = perimeter ÷ 2
    max_m = isqrt(k)
    
    for m in 2:max_m
        if k % m == 0
            n = (k ÷ m) - m
            if m > n > 0
                a = m^2 - n^2
                b = 2 * m * n
                c = m^2 + n^2
                return (a, b, c)
            end
        end
    end
    
    return nothing 
end

# ╔═╡ 55531be5-9ebb-43bd-a265-3c82a94267ac
find_triplet(1000) |> prod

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
# ╠═1973f2a0-c734-11f1-94f6-59960cf9f62c
# ╠═55531be5-9ebb-43bd-a265-3c82a94267ac
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
