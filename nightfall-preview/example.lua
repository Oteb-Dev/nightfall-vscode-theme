-- Metatables, closures, coroutines, varargs, patterns and long strings.
local Palette = {}
Palette.__index = Palette

function Palette.new(values)
    return setmetatable({ values = values, reads = 0 }, Palette)
end

function Palette:__index(key)
    if key == "count" then
        return #self.values
    end

    return rawget(Palette, key)
end

function Palette:each()
    local index = 0

    return function()
        index = index + 1
        local item = self.values[index]

        if item then
            self.reads = self.reads + 1

            return index, item.name, item.value
        end
    end
end

local function describe(name, value, ...)
    local labels = table.concat({ ... }, ", ")

    return string.format("%s = %s [%s]", name, value, labels)
end

local palette = Palette.new({
    { name = "background", value = "#11131B" },
    { name = "foreground", value = "#F8F8F2" },
    { name = "accent", value = "#7DD3FC" },
})

local function async_items(items)
    return coroutine.create(function()
        for _, item in ipairs(items) do
            coroutine.yield(item.name, item.value)
        end
    end)
end

for index, name, value in palette:each() do
    print(index, describe(name, value, "preview", "dark"), value:match("^#(%x%x)"))
end

local thread = async_items(palette.values)

while coroutine.status(thread) ~= "dead" do
    local ok, name, value = coroutine.resume(thread)

    if ok and name then
        print(name, value)
    end
end

local message = [=[
Long-bracket string: ${not_interpolated}
Pattern captures: ^#(%x%x)(%x%x)(%x%x)$
]=]

print(message, palette.count)
