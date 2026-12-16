--!native
--!optimize 2

-- Local-only entry point for saveinstance.luau.
-- Usage:
--   local SSI = loadstring(readfile("saveinstance-stream-local.luau"), "SSI")()
--   SSI({ StreamIn = true, Decompile = true, ShowStatus = true })

print("[USSI Stream Local] Loading")

local isStudio = false
pcall(function()
	isStudio = game:GetService("RunService"):IsStudio()
end)

local executorGlobals = {
	writefile = rawget(_G, "writefile"),
	loadstring = rawget(_G, "loadstring") or loadstring,
	readfile = rawget(_G, "readfile"),
	getgenv = rawget(_G, "getgenv"),
}

if isStudio then
	return error("[USSI Stream Local] Executor-only script: Roblox Studio is not an executor. Use game:HttpGet/loadstring/save APIs only with Studio-compatible alternatives or run this script in an executor.", 2)
end

if type(executorGlobals.loadstring) ~= "function" or type(executorGlobals.writefile) ~= "function" then
	return error("[USSI Stream Local] Executor-only script: missing loadstring/writefile APIs", 2)
end

local source = _G.USSI_LOCAL_SOURCE
if type(source) ~= "string" or source == "" then
	local localReadfile = rawget(_G, "readfile")
	if type(localReadfile) == "function" then
		local ok, fileSource = pcall(localReadfile, "saveinstance.luau")
		if ok then
			source = fileSource
		end
	end
end

if type(source) ~= "string" or source == "" then
	return error("[USSI Stream Local] saveinstance.luau was not found. Set _G.USSI_LOCAL_SOURCE or put saveinstance.luau next to this script.", 2)
end

local compileOk, loader = pcall(function()
	return loadstring(source, "UniversalSynSaveInstance")
end)
if not compileOk or type(loader) ~= "function" then
	return error("[USSI Stream Local] Failed to compile saveinstance.luau: " .. tostring(loader), 2)
end

local runOk, SSI = xpcall(loader, debug.traceback)
if not runOk or type(SSI) ~= "function" then
	return error("[USSI Stream Local] Failed to initialize saveinstance.luau: " .. tostring(SSI), 2)
end

print("[USSI Stream Local] Ready")

return function(...)
	local options = {
		StreamIn = true,
		StreamMode = "fly",
		StreamTerrain = false,
		StreamPreserveChunks = false,
		StreamMaxPasses = 0,
		Decompile = true,
		ShowStatus = true,
		ReadMe = false,
	}

	local args = table.pack(...)
	local passthrough = table.create(args.n + 1)
	passthrough[1] = options
	for i = 1, args.n do
		passthrough[i + 1] = args[i]
	end

	print("[USSI Stream Local] Starting stream/save run")
	local callOk, result = pcall(SSI, table.unpack(passthrough, 1, passthrough.n))
	if not callOk then
		warn("[USSI Stream Local] Save failed:", result)
		return nil
	end

	print("[USSI Stream Local] Save completed")
	return result
end
