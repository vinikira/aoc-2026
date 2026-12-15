local h = require("helpers")

local function solution1(input)
    local paths = { r = "o", o = "y", y = "g", g = "b", b = "v", v = "r" }
    local counter = 0
    local cursor = "r"

    for char in string.gmatch(input, ".") do
        local start = true

        while true do
            if not start and cursor == char then
                break
            else
                counter = counter + 1
            end

            start = false
            cursor = paths[cursor]
        end
    end

    return counter
end

local function solution2(input)
    local sorted_chars = { "r", "v", "b", "g", "y", "o" }
    local bucket = {}
    local new_instruction = {}

    for char in string.gmatch(input, ".") do
        bucket[char] = (bucket[char] or 0) + 1
    end

    for _, char in ipairs(sorted_chars) do
        local amount = bucket[char]

        if not amount then
            goto continue
        end

        for _ = 1, amount do
            table.insert(new_instruction, char)
        end

        ::continue::
    end

    local new_instruction_str = table.concat(new_instruction, "")

    return solution1(new_instruction_str)
end

local function main()
    local input_file_path = arg[1]

    if not input_file_path then
        io.stderr:write("You must provide the input file path.\n")

        os.exit(1)
    end

    local examples = {
        { "roygbv", 11 },
        { "vbgyor", 30 },
        { "vvvvvv", 35 },
    }

    for i, case in ipairs(examples) do
        local result = solution1(case[1])

        print("-------------")
        print("Example Part 1 - " .. i)
        print("-------------")
        print(case[1])
        print("Result = " .. result .. " Expected = " .. case[2])
        print()
    end

    local input = h.trim(io.open(input_file_path, "r"):read("a*"))

    local result1 = solution1(input)

    print("-------------")
    print("Part 1")
    print("-------------")
    print("Result = " .. result1)
    print()

    local example2 = "rybryb"
    local result_example2 = solution2(example2)

    print("-------------")
    print("Example Part 2")
    print("-------------")
    print(example2)
    print("Result = " .. result_example2 .. " Expected = 32")
    print()

    local result2 = solution2(input)

    print("-------------")
    print("Part 2")
    print("-------------")
    print("Result = " .. result2)
end

main()
