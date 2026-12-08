local h = require("helpers")

local function parse_input(input)
    input = h.trim(input)

    local rows = h.split_lines(input)
    local row_len = #rows
    local cells = {}
    local column_len = 0

    for i = 1, row_len do
        local row = rows[i]
        local column = 0

        for cell in string.gmatch(row, ".") do
            if not cell then goto continue end

            column = column + 1

            cells[i * row_len + column] = cell

            ::continue::
        end

        if column_len == 0 then column_len = column end
    end

    return { cells = cells, row_len = row_len, column_len = column_len }
end

local function check_square(map, row, col)
    local squares_found = 0
    local distance = 0

    for j = col + 1, map.column_len do
        local cell = map.cells[row * map.row_len + j]

        distance = distance + 1

        if cell == "#" then
            local new_row = row + distance
            local cell1 = map.cells[new_row * map.row_len + col]
            local cell2 = map.cells[new_row * map.row_len + j]

            if cell1 == "#" and cell2 == "#" then
                squares_found = squares_found + 1
            end
        end
    end

    return squares_found
end

local function solution1(input)
    local map = parse_input(input)
    local squares = 0

    for row = 1, map.row_len do
        for col = 1, map.column_len do
            local cell = map.cells[row * map.row_len + col]

            if cell == "#" then
                squares = squares + check_square(map, row, col)
            end
        end
    end

    return squares
end

local function vec_key(vec)
    return vec[1] .. ":" .. vec[2]
end

local function solution2(input)
    local map = parse_input(input)
    local squares = 0
    local trees = {}
    local trees_cache = {}

    for row = 1, map.row_len do
        for col = 1, map.column_len do
            local cell = map.cells[row * map.row_len + col]

            if cell == "#" then
                local vec = { row, col }

                trees_cache[vec_key(vec)] = true
                table.insert(trees, vec)
            end
        end
    end

    for i, a in ipairs(trees) do
        for j, b in ipairs(trees) do
            if i == j then goto continue end

            local dx = b[1] - a[1]
            local dy = b[2] - a[2]

            local c1 = { b[1] - dy, b[2] + dx }
            local d1 = { a[1] - dy, a[2] + dx }

            if trees_cache[vec_key(c1)] and trees_cache[vec_key(d1)] then
                squares = squares + 1
            end

            ::continue::
        end
    end

    return math.floor(squares / 4)
end


local function main()
    local input_file_path = arg[1]

    if not input_file_path then
        io.stderr:write("You must provide the input file path.\n")

        os.exit(1)
    end

    local examples1 = {
        -- 1 square
        { 1, [[
#...#
.....
.....
.....
#...#
        ]] },
        { 1, [[
.#..#
.....
.....
.#..#
.....
        ]] },
        { 1, [[
.....
.....
.##..
.##..
.....
        ]] },
        { 1, [[
#.###
.##.#
##.##
.#.#.
.##.#
        ]] },
        -- 2 squares
        { 2, [[
#..#
.##.
.##.
#..#
        ]] },
        { 2, [[
#...#
.....
..#.#
.....
#.#.#
        ]] },
        { 2, [[
#...#..
.......
..#...#
.......
#...#..
.......
..#...#
        ]] },
        { 2, [[
.##..
.##.#
.....
#.##.
..##.
        ]] },
        -- 5 squares
        { 5, [[
#.#.#
.....
#.#.#
.....
#.#.#
        ]] },
        -- 30 squares
        { 30, [[
#####
#####
#####
#####
#####
        ]] }
    }

    for i, example in ipairs(examples1) do
        print("--------------------------------------------------")
        print("Example Part 1 - " .. i)
        print("--------------------------------------------------")

        local result = solution1(example[2])

        print("Result = " .. result .. " Expected = " .. example[1])
        print()
    end

    local input = h.trim(io.open(input_file_path, "r"):read("a*"))

    local result1 = solution1(input)

    print("--------------------------------------------------")
    print("Part 1")
    print("--------------------------------------------------")
    print("Result = " .. result1)
    print()

    local examples2 = {
        { 1, [[
#...#
.....
.....
.....
#...#
        ]] },
        { 1, [[
.#...
....#
.....
#....
...#.
        ]] },
        { 1, [[
..#..
.....
#...#
.....
..#..
        ]] },
        { 1, [[
....#..
.......
#......
.......
......#
.......
..#....
        ]] },
        { 6, [[
#..#..#
.......
.......
#..#..#
.......
.......
#..#..#
        ]] },
        { 6, [[
..#....
....#..
.#....#
...#...
#....#.
..#....
....#..
        ]] },

        { 5, [[
#.###
.##.#
##.##
.#.#.
.##.#
        ]] },

        { 196, [[
#######
#######
#######
#######
#######
#######
#######
        ]] }
    }

    for i, example in ipairs(examples2) do
        print("--------------------------------------------------")
        print("Example Part 2 - " .. i)
        print("--------------------------------------------------")

        local result = solution2(example[2])

        print("Result = " .. result .. " Expected = " .. example[1])
        print()
    end

    local result2 = solution2(input)

    print("--------------------------------------------------")
    print("Part 2")
    print("--------------------------------------------------")
    print("Result = " .. result2)
end

main()
