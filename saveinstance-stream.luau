--!native
--!optimize 2

-- Lightweight entry point: streaming + saving only, with decompiling and status enabled.
local SOURCE_URL = "https://raw.githubusercontent.com/externaldarkwolfx/unofficial-UniversalSynSaveInstance/main/saveinstance.luau"

print("[USSI Stream] Loading lightweight saveinstance entry point")
print("[USSI Stream] Step 1: downloading source")

local ok, source = pcall(function()
	return (game :: any):HttpGet(SOURCE_URL, true)
end)
print("[USSI Stream] Download result:", ok, type(source), source and #source or 0)
if not ok or type(source) ~= "string" or source == "" then
	return error("[USSI Stream] Failed to download saveinstance source: " .. tostring(source), 2)
end

print("[USSI Stream] Step 2: compiling source")
local compileOk, loader, compileErr = pcall(function()
	if type(loadstring) ~= "function" then
		return nil, "loadstring unavailable"
	end
	return loadstring(source, "UniversalSynSaveInstance")
end)
print("[USSI Stream] Compile result:", compileOk, type(loader), tostring(compileErr))
if not compileOk or type(loader) ~= "function" then
	return error("[USSI Stream] Failed to compile saveinstance source: " .. tostring(loader or compileErr), 2)
end

print("[USSI Stream] Step 3: initializing saveinstance")
local runOk, synsaveinstance = xpcall(loader, debug.traceback)
print("[USSI Stream] Initialization result:", runOk, type(synsaveinstance))
if not runOk or type(synsaveinstance) ~= "function" then
	return error("[USSI Stream] Failed to initialize saveinstance: " .. tostring(synsaveinstance), 2)
end

print("[USSI Stream] Step 4: ready")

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
		SafeMode = false,
		KillAllScripts = false,
		BoostFPS = false,
	}

	local args = table.pack(...)
	local passthrough = table.create(args.n + 1)
	passthrough[1] = options
	for i = 1, args.n do
		passthrough[i + 1] = args[i]
	end

	print("[USSI Stream] Starting stream/save run")
	local callOk, result = pcall(synsaveinstance, table.unpack(passthrough, 1, passthrough.n))
	if not callOk then
		warn("[USSI Stream] Save failed:", result)
		return nil
	end
	print("[USSI Stream] Save completed")
	return result
end
