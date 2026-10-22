### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 36e324c0-c7ff-11f1-a13d-21501c73239c
function solve()
    best_p = 0
    max_solutions = 0
    
    for p in 12:2:1000
        current_solutions = 0
        
        for a in 1:div(p, 3)
            numerator = p^2 - 2 * p * a
            denominator = 2 * (p - a)
            
            if numerator % denominator == 0
                current_solutions += 1
            end
        end
        
        if current_solutions > max_solutions
            max_solutions = current_solutions
            best_p = p
        end
    end
    
    return best_p
end

# ╔═╡ 67f6dacd-1363-4d3c-8bf8-2a76f71aab55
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
# ╠═36e324c0-c7ff-11f1-a13d-21501c73239c
# ╠═67f6dacd-1363-4d3c-8bf8-2a76f71aab55
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
