### A Pluto.jl notebook ###
# v1.0.4

using Markdown
using InteractiveUtils

# ╔═╡ 81684710-141c-44d8-806d-4057d96df338
letter_value = c -> Int(c) - 64

# ╔═╡ ea952abd-4297-4ae6-8a7a-838645c1ea73
word_value = word -> word |> collect .|> letter_value |> sum

# ╔═╡ 8b3d288e-c74d-11f1-a815-f33885884081
open("022_names.txt") do f
	f |>
	readline |>
	x-> split(x, ',') |>
	x-> strip.(x, '"') |>
	sort! |>
	enumerate |>
	x -> sum(((idx, name),) -> idx * word_value(name), x)
end

# ╔═╡ Cell order:
# ╠═81684710-141c-44d8-806d-4057d96df338
# ╠═ea952abd-4297-4ae6-8a7a-838645c1ea73
# ╠═8b3d288e-c74d-11f1-a815-f33885884081
