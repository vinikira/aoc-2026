function main()
    local example = "57\n57\n55\n57\n76\n78\n57\n45\n43\n78\n43\n76\n43\n78\n57\n45\n57\n76\n43\n43\n76"
    local result1, result2 = solution(example)

    print("Example Part 1")
    print("-------------")
    print("Result = " .. result1 .. " Expected = 186276")
    print("-------------")

    print("Example Part 2")
    print("-------------")
    print("Result = " .. result2 .. " Expected = 193050")
    print("-------------")

    local input = io.open("input.txt", "r"):read("*a")
    local result_part1, result_part2 = solution(input)

    print("Part 1")
    print("-------------")
    print("Result " .. result_part1)
    print("-------------")

    print("Part 2")
    print("-------------")
    print("Result " .. result_part2)
    print("-------------")

    io.flush()
end

function solution(input)
    local lines = split_lines(input)
    local ranking = {}

    for _index, value in ipairs(lines) do
        ranking[value] = (ranking[value] or 0) + 1
    end

    local keys = {}

    for key in pairs(ranking) do
        table.insert(keys, key)
    end

    table.sort(keys, function(a, b)
        return ranking[b] < ranking[a]
    end)

    local part1_result = tonumber(keys[1]) * tonumber(keys[2]) * tonumber(keys[3])
    local part2_result = tonumber(keys[#keys]) * tonumber(keys[#keys - 1]) * tonumber(keys[#keys - 2])

    return part1_result, part2_result
end

function split_lines(str)
    local sep = "\n"
    local result = {}

    for part in string.gmatch(str, "([^" .. sep .. "]+)") do
        table.insert(result, part)
    end

    return result
end

function print_list(lst) 
    for i, v in ipairs(lst) do
         print(i, v)
    end
end

function print_table(tbl) 
    for k, v in pairs(tbl) do
         print(k, v)
    end
end

main()
