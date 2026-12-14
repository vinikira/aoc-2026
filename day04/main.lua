local h = require("helpers")

local function solution1(input)
    input = h.split_lines(h.trim(input))
    local question_mark = string.byte("?")
    local total = 0

    for _, instruction in ipairs(input) do
        instruction = h.trim(instruction)
        local instruction_len = string.len(instruction)

        for p = 1, instruction_len do
            local pattern = {}
            local success = true

            for i = 1, instruction_len do
                local col = ((i - 1) % p) + 1
                local b = string.byte(instruction, i)

                if b == question_mark then
                    goto continue
                end

                if pattern[col] == nil then pattern[col] = b end

                if pattern[col] ~= b then
                    success = false
                    break
                end

                ::continue::
            end

            if success then
                total = total + p
                break
            end
        end
    end

    return total
end

local function solution2(input)
    input = table.concat(h.split_lines(h.trim(input)), "")

    return solution1(input)
end

local function main()
    local input_file_path = arg[1]

    if not input_file_path then
        io.stderr:write("You must provide the input file path.\n")

        os.exit(1)
    end

    local example1 = [[
rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???
    ]]

    print("--------------------------------------------------")
    print("Example Part 1")
    print("--------------------------------------------------")

    local example_result = solution1(example1)

    print("Result = " .. example_result .. " Expected = 16")
    print()

    local input = h.trim(io.open(input_file_path, "r"):read("a*"))

    local result1 = solution1(input)

    print("--------------------------------------------------")
    print("Part 1")
    print("--------------------------------------------------")
    print("Result = " .. result1)
    print()


    local result2 = solution2(input)

    print("--------------------------------------------------")
    print("Part 2")
    print("--------------------------------------------------")
    print("Result = " .. result2)
    print()
end

main()
