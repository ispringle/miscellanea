### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 99c26cf4-c757-11f1-bff3-d3f052225c4c
function solve(n_digits = 1000)
    a::BigInt = 1
    b::BigInt = 1
    idx = 2
    limit = BigInt(10)^(n_digits - 1)

    while b < limit
        a, b = b, a + b
        idx += 1
    end

    return idx
end

# ╔═╡ 93aba528-d19b-4d2e-b3af-b9cbe908b96e
solve()

# ╔═╡ Cell order:
# ╠═99c26cf4-c757-11f1-bff3-d3f052225c4c
# ╠═93aba528-d19b-4d2e-b3af-b9cbe908b96e
