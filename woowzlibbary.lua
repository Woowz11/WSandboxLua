local lib = {}

lib.Enum = {
	PrintType = {Default,Warning,Error}
}

function lib.ToString(object)
	return tostring(object)
end

function lib.FullPrint(message,trinttype)
	love.graphics.print(lib.ToString(message))
end

function lib.Print(message)
	lib.FullPrint(message,lib.Enum.PrintType.Default)
end

return lib