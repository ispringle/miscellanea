### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 71ec8f2c-c7da-11f1-97ee-8d3e676bba58
function solve(grid_size=1001)
    total_sum = 1 
    
    for step in 2:2:(grid_size - 1)
        top_right = (step + 1)^2        
        total_sum += 4 * top_right - 6 * step
    end
    
    return total_sum
end

# ╔═╡ a306b419-fece-4806-8fa1-25b0a95bf466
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
# ╠═71ec8f2c-c7da-11f1-97ee-8d3e676bba58
# ╠═a306b419-fece-4806-8fa1-25b0a95bf466
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
