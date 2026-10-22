### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 970494fe-c801-11f1-9d99-613c902ca2f1
function getdigit(n)
    digits_in_bracket = 1
    count_of_numbers = 9
    start_number = 1
    
    while n > digits_in_bracket * count_of_numbers
        n -= digits_in_bracket * count_of_numbers
        digits_in_bracket += 1
        count_of_numbers *= 10
        start_number *= 10
    end
    
    actual_number = start_number + div(n - 1, digits_in_bracket)
    
    digit_index = rem(n - 1, digits_in_bracket) + 1
    num_str = string(actual_number)
    
    return parse(Int, num_str[digit_index])
end

# ╔═╡ d11aaf7a-8d5f-4f4c-8bac-aa87d67a292b
prod(getdigit(t) for t in [1, 10, 100, 1000, 10000, 100000, 1000000])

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
# ╠═970494fe-c801-11f1-9d99-613c902ca2f1
# ╠═d11aaf7a-8d5f-4f4c-8bac-aa87d67a292b
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
