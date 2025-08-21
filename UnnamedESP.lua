do
	local CustomDrawing
	if (typeof(readfile) == 'function' and typeof(loadstring) == 'function') then
		local ok, src = pcall(readfile, 'UESP_Drawing.lua')
		if ok and src then
			local fn = loadstring(src)
			local ok2, lib = pcall(fn)
			if ok2 and typeof(lib) == 'table' and lib.new then
				CustomDrawing = lib
			end
		end
	end
	if CustomDrawing then
		Drawing = CustomDrawing
	end
end
assert(Drawing, 'exploit not supported')

if not syn and not PROTOSMASHER_LOADED then print'Unnamed ESP only officially supports Synapse and Protosmasher! If you\'re an exploit developer and have added drawing API to your exploit, try setting syn as true then checking if that works, otherwise, DM me on discord @ cppbook.org#1968 or add an issue to the Unnamed ESP Github Repository and I\'ll see it through email!' end

if not cloneref then cloneref = function(o) return o end end

local UserInputService = cloneref(game:GetService'UserInputService')
local HttpService = cloneref(game:GetService'HttpService')
local TweenService = cloneref(game:GetService'TweenService')
local RunService = cloneref(game:GetService'RunService')
local Players = game:GetService'Players'
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()
local V2New = Vector2.new
local V3New = Vector3.new
local WTVP = Camera.WorldToViewportPoint
local WorldToViewport = function(...) return WTVP(Camera, ...) end
local Menu = {}
local MouseHeld = false