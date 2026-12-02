local h = require("../helpers")

local function solution(input)
    local lines = h.split_lines(input)
    local ranking = {}

    for _, value in ipairs(lines) do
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

local function main()
    local input_file_path = arg[1]

    if not input_file_path then
        io.stderr:write("You must provide the input file path.\n")

        os.exit(1)
    end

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

    local input = io.open(input_file_path, "r"):read("*a")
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

main()
