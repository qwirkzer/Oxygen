local Filesystem = {}

function Filesystem.CreateFolder(path: string)
	if not isfolder(path) then
		for _, part in path:gmatch("[^/]+") do
			if not isfolder(part) then
				makefolder(part)
			end
		end
	else
		return "folder already exists: " .. path
	end
end

return Filesystem
