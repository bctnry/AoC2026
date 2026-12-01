a :: Dict{Int32, Int32} = Dict()

# for line in eachline("d1_1_test.txt")
for line in eachline("d1_1_input.txt")
    if line |> strip |> isempty
        continue
    end
    n = parse(Int32, line)
    if ! (n in a |> keys)
        a[n] = 0
    end
    a[n] += 1
end

res = sort(collect(a |> pairs), by=(x -> x.second), order=Base.Order.Reverse)
print(res[1].first * res[2].first * res[3].first)

