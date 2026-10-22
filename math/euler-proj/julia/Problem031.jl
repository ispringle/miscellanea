### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 453a8bf3-ea9f-4530-a916-88f2b8176fc8
function solve()
    target = 200
    coins = [1, 2, 5, 10, 20, 50, 100, 200]
    
    ways = zeros(Int, target + 1)
    ways[1] = 1

    for coin in coins
        for amount in coin:target
            ways[amount + 1] += ways[amount - coin + 1]
        end
    end

    return ways[target + 1]
end

# ╔═╡ 9c7bab7b-282c-40f5-a4f7-7251b38001b2
solve()

# ╔═╡ Cell order:
# ╠═453a8bf3-ea9f-4530-a916-88f2b8176fc8
# ╠═9c7bab7b-282c-40f5-a4f7-7251b38001b2
