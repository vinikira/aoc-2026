local M = {}

function M.split_lines(str, sep)
    sep = sep or "\n"
    local result = {}

    for part in string.gmatch(str, "([^" .. sep .. "]+)") do
        table.insert(result, part)
    end

    return result
end

function M.print_list(lst)
    for i, v in ipairs(lst) do
        print(i, v)
    end
end

function M.print_table(tbl)
    for k, v in pairs(tbl) do
        print(k, v)
    end
end

function M.trim(str)
    return str:match("^%s*(.-)%s*$")
end

return M
