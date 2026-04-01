-- auto

local p=game.Players.LocalPlayer
local c=workspace.CurrentCamera
local v=game:GetService("VirtualUser")

local a=false
local m=false
local as=0.1
local ms=16

c.FieldOfView=50

local g=Instance.new("ScreenGui",game.CoreGui)
local fr=Instance.new("Frame",g)
fr.Size=UDim2.new(0,180,0,160)
fr.Position=UDim2.new(0.4,0,0.3,0)

local function b(t,y,f)
	local x=Instance.new("TextButton",fr)
	x.Size=UDim2.new(1,0,0,30)
	x.Position=UDim2.new(0,0,0,y)
	x.Text=t
	x.MouseButton1Click:Connect(f)
end

b("A",0,function()a=not a end)
b("M",30,function()m=not m end)
b("+A",60,function()as=math.max(0.01,as-0.02)end)
b("-A",90,function()as=as+0.02 end)
b("+S",120,function()ms=ms+5 end)
b("-S",150,function()ms=math.max(5,ms-5)end)

spawn(function()
	while true do task.wait(as)
		if a then v:ClickButton1(Vector2.new()) end
	end
end)

spawn(function()
	while true do task.wait(0.1)
		if m then
			local ch=p.Character
			if ch and ch:FindFirstChild("Humanoid") then
				ch.Humanoid.WalkSpeed=ms
				ch.Humanoid:Move(Vector3.new(0,0,-1),true)
			end
		end
	end
end)
