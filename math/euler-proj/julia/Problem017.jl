### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 8e26f6de-c747-11f1-8b79-49b3ae0465d0
const WORDS = Dict{Int, Int}(
    0 => 0,  1 => 3,  2 => 3,  3 => 5,  4 => 4,  5 => 4,
    6 => 3,  7 => 5,  8 => 5,  9 => 4, 10 => 3, 11 => 6, 
    12 => 6, 13 => 8, 14 => 8, 15 => 7, 16 => 7, 17 => 9,
    18 => 8, 19 => 8, 20 => 6, 30 => 6, 40 => 5, 50 => 5,
    60 => 5, 70 => 7, 80 => 6, 90 => 6
)

# ╔═╡ 3c6cebc6-99df-4cac-871a-b86b2bbace58
function letter_count(n)
    n == 1000 && return 11
    n <= 20   && return WORDS[n]
    n < 100   && return WORDS[n - n % 10] + letter_count(n % 10)
    
    has_and = (n % 100 != 0) ? 3 : 0
    return WORDS[n ÷ 100] + 7 + has_and + letter_count(n % 100)
end

# ╔═╡ 730818a8-b1c7-4eca-a844-75d238fcf247
1:1000 .|> letter_count |> sum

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
# ╠═8e26f6de-c747-11f1-8b79-49b3ae0465d0
# ╠═3c6cebc6-99df-4cac-871a-b86b2bbace58
# ╠═730818a8-b1c7-4eca-a844-75d238fcf247
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
