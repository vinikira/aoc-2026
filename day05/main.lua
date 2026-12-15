local h = require("helpers")

local function parse_command(command)
    local a_buf = {}
    local b_buf = {}
    local op = "insert"
    local tmp = a_buf

    for char in string.gmatch(command, ".") do
        if char == "[" or char == "-" then
            goto continue
        elseif char == "]" then
            local a = tonumber(table.concat(a_buf, ""))
            local b = tonumber(table.concat(b_buf, ""))

            return op, a, b
        elseif char == ">" then
            op = "replace"
            tmp = b_buf
        elseif char == "*" or char == "/" then
            op = char
        else
            table.insert(tmp, char)
        end

        ::continue::
    end
end

local function update_screen(screen, result)
    if string.len(result) > 4 then
        return screen
    end

    return result
end

local function process_command(current, command)
    local screen = tostring(current)

    if command == "[bksp]" then
        screen = string.sub(screen, 0, #screen - 1)

        if screen == "" then
            screen = "0"
        end
    elseif command == "[oct]" then
        local n = tonumber(string.format("%o", screen)) or 0

        screen = update_screen(screen, tostring(n))
    else
        local op, a, b = parse_command(command)
        local n = 0

        if op == "*" then
            n = tonumber(screen) * a
        elseif op == "/" then
            n = math.modf(tonumber(screen) / a)
        elseif op == "insert" then
            if screen == "0" then
                n = a
            else
                n = tonumber(screen .. a) or 0
            end
        elseif op == "replace" then
            local str = string.gsub(screen, a, b)

            n = tonumber(str) or 0
        end

        screen = update_screen(screen, tostring(n))
    end

    return screen
end

local function parse_input(input)
    input = h.trim(input)

    local commands = {}

    for command in string.gmatch(input, "%S+") do
        commands[#commands + 1] = command
    end

    return commands
end

local function process_commands(input, max)
    local total = 0
    local queue = { { value = 0, steps = 0 } }
    local visited = {}
    local index = 1
    local commands = parse_input(input)

    while index <= #queue do
        local current = queue[index]
        index = index + 1

        if current.steps == max then break end

        for _, command in ipairs(commands) do
            local result = process_command(current.value, command)

            if not visited[result] then
                visited[result] = true

                table.insert(queue, { value = result, steps = current.steps + 1 })
            end
        end
    end

    for key, _ in pairs(visited) do
        total = total + key
    end

    return total
end

local function solution1(input)
    return process_commands(input, 3)
end

local function solution2(input)
    return process_commands(input, math.huge)
end

local function main()
    local input_file_path = arg[1]

    if not input_file_path then
        io.stderr:write("You must provide the input file path.\n")

        os.exit(1)
    end

    local example = "[9] [*9] [/2] [1->9] [oct] [bksp]"

    print("--------------------------------------------------")
    print("Example Part 1")
    print("--------------------------------------------------")

    local example_result1 = solution1(example)

    print("Result = " .. example_result1 .. " Expected = 4268")
    print()

    local input = h.trim(io.open(input_file_path, "r"):read("a*"))

    local result1 = solution1(input)

    print("--------------------------------------------------")
    print("Part 1")
    print("--------------------------------------------------")
    print("Result = " .. result1)
    print()

    print("--------------------------------------------------")
    print("Example Part 2")
    print("--------------------------------------------------")

    local example_result2 = solution2(example)

    print("Result = " .. example_result2 .. " Expected = 35332647")
    print()

    local result2 = solution2(input)

    print("--------------------------------------------------")
    print("Part 2")
    print("--------------------------------------------------")
    print("Result = " .. result2)
    print()
end

main()
