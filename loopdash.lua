--PART 1/6
local CONFIG = {
DASH_DELAY = 0.3,
AIM_DURATION = 0.6,
SHIFTLOCK_FIX = true,
UNSHIFTLOCK = true,
KILL_GYROS = true,
SHIFTLOCK_BACK = 0.08,
ABOVE_STOP = true,
ABOVE_HEIGHT = 4,
ABOVE_RADIUS = 6,
ACCURACY = 1,
JUMP_POWER = 0,
JUMP_DELAY = 0.15,
STEER_DELAY = 0.2,
OVAL_LENGTH = 0,
OVAL_FALLBACK_LENGTH = 12,
OVAL_ASPECT = 0.6,
OVAL_FILL = 0.7,
OVAL_DIRECTION = 1,
LOOKAHEAD = 0.8,
RETURN_FROM = 0.65,
RETURN_RAMP = 0.2,
MAX_TURN_DEG = 2400,
DISABLE_AUTOROTATE = true,
AUTO_M1 = false,
HIT_LEAD = 0.12,
FALLBACK_DASH_TIME = 0.8,
MAX_TARGET_DISTANCE = 25,
DEBUG_INTERVAL = 0.1,
TAP_HOLD = 0.05,
REQUIRE_ALIVE = true,
}
local CONFIG_FILE = "AutoLoopDash_config.json"
local SCHEMA = {
{ section = "Timing" },
{ key = "DASH_DELAY", label = "Dash delay", desc = "Seconds after the uppercut", min = 0, max = 2, step = 0.05, dec = 2 },
{ key = "STEER_DELAY", label = "Steer delay", desc = "Seconds after the dash fires", min = 0, max = 1, step = 0.05, dec = 2 },
{ section = "Oval" },
{ key = "OVAL_LENGTH", label = "Oval reach", desc = "Studs from the enemy, 0 = auto", min = 0, max = 60, step = 1, dec = 1 },
{ key = "OVAL_ASPECT", label = "Oval width", desc = "Width / length, 1 = round", min = 0.2, max = 1.5, step = 0.05, dec = 2 },
{ key = "OVAL_FILL", label = "Oval size", desc = "Share of the dash distance used", min = 0.3, max = 1.2, step = 0.05, dec = 2 },
{ key = "OVAL_DIRECTION", kind = "side", label = "Flip side", desc = "A or B, flip if it swings the wrong way" },
{ key = "OVAL_FALLBACK_LENGTH", label = "Fallback reach", desc = "Studs, if speed is unmeasured", min = 2, max = 60, step = 1, dec = 0 },
{ section = "Steering" },
{ key = "MAX_TURN_DEG", label = "Turn speed", desc = "Degrees per second", min = 90, max = 6000, step = 100, dec = 0 },
{ key = "LOOKAHEAD", label = "Look-ahead", desc = "Radians ahead on the oval", min = 0.1, max = 2, step = 0.1, dec = 1 },
{ key = "RETURN_FROM", label = "Return from", desc = "Dash progress where it turns to the enemy", min = 0.2, max = 0.95, step = 0.05, dec = 2 },
{ key = "RETURN_RAMP", label = "Return ramp", desc = "Progress span of that turn", min = 0.05, max = 0.6, step = 0.05, dec = 2 },
{ key = "AIM_DURATION", label = "Aim time", desc = "Seconds it aims, then holds. 0 = whole dash", min = 0, max = 3, step = 0.05, dec = 2 },
{ key = "ACCURACY", label = "Accuracy", desc = "1 = tight on the path, lower = looser", min = 0.2, max = 1, step = 0.05, dec = 2 },
{ key = "SHIFTLOCK_FIX", kind = "bool", label = "Shift lock bypass", desc = "Shift lock is off while it aims" },
{ key = "UNSHIFTLOCK", kind = "bool", label = "Real shift lock off", desc = "Toggles shift lock off while aiming, back after" },
{ key = "KILL_GYROS", kind = "bool", label = "Pause gyros", desc = "Pauses the game's own turn-to-camera while aiming" },
{ key = "SHIFTLOCK_BACK", label = "Shift lock back", desc = "Seconds before the hit it returns", min = -0.5, max = 0.5, step = 0.01, dec = 2 },
{ key = "ABOVE_STOP", kind = "bool", label = "Stop when above", desc = "Aim off when the enemy is over you" },
{ key = "ABOVE_HEIGHT", label = "Above height", desc = "Studs the enemy is higher than you", min = 1, max = 30, step = 0.5, dec = 1 },
{ key = "ABOVE_RADIUS", label = "Above radius", desc = "Sideways studs that still count", min = 1, max = 30, step = 0.5, dec = 1 },
{ key = "DISABLE_AUTOROTATE", kind = "bool", label = "Lock auto-rotate", desc = "While steering, restored after" },
{ section = "Jump" },
{ key = "JUMP_POWER", label = "Jump power", desc = "0 = no jump during the dash", min = 0, max = 150, step = 5, dec = 0 },
{ key = "JUMP_DELAY", label = "Jump delay", desc = "Seconds after the dash fires", min = 0, max = 1, step = 0.05, dec = 2 },
{ section = "Hit" },
{ key = "AUTO_M1", kind = "bool", label = "Auto M1", desc = "Tap M1 as the dash ends" },
{ kind = "m1", label = "M1 button", desc = "Needed for Auto M1" },
{ key = "HIT_LEAD", label = "Hit lead", desc = "Seconds before the dash ends", min = 0, max = 0.5, step = 0.01, dec = 2 },
{ key = "FALLBACK_DASH_TIME", label = "Dash length", desc = "Seconds, if its animation is not seen", min = 0.2, max = 3, step = 0.05, dec = 2 },
{ key = "MAX_TARGET_DISTANCE", label = "Target range", desc = "Studs from you", min = 5, max = 100, step = 1, dec = 0 },
}
local DEFAULTS = {}
for key, value in pairs(CONFIG) do
DEFAULTS[key] = value
end
local THEME = {
window = Color3.fromRGB(17, 18, 23),
header = Color3.fromRGB(23, 25, 32),
card = Color3.fromRGB(28, 31, 40),
field = Color3.fromRGB(20, 22, 29),
stroke = Color3.fromRGB(46, 50, 63),
text = Color3.fromRGB(236, 239, 246),
sub = Color3.fromRGB(138, 145, 161),
accent = Color3.fromRGB(86, 138, 255),
on = Color3.fromRGB(50, 200, 120),
off = Color3.fromRGB(226, 84, 84),
warn = Color3.fromRGB(240, 182, 62),
track = Color3.fromRGB(58, 63, 78),
}
local TWO_PI = math.pi * 2
local MIN_MEASURE_SPEED = 5
local ABOVE_MIN_PHI = 1.5
local PHI_WINDOW = 1.0
local PHI_STEPS = 20
local UPPERCUT_IDS = { ["10503381238"] = true, ["13379003796"] = true }
local DASH_IDS = { ["10479335397"] = true }
local function service(name)
local ok, s = pcall(function()
return game:GetService(name)
end)
if ok then
return s
end
return nil
end
local Players = service("Players")
local UserInputService = service("UserInputService")
local RunService = service("RunService")
local GuiService = service("GuiService")
local TweenService = service("TweenService")
local HttpService = service("HttpService")
local VirtualInputManager = service("VirtualInputManager")
local env = (getgenv and getgenv()) or _G
if env.AutoLoopDash and env.AutoLoopDash.Destroy then
pcall(env.AutoLoopDash.Destroy)
end
local localPlayer = Players.LocalPlayer
local enabled = false
local picking = false
local m1Target = nil
local state = "idle"
local detectTime, dashAt, lastDebug = 0, 0, 0
local dashTrack = nil
local targetModel = nil
local aiming = false
local aimStopped = false
local savedRotation = nil
local shiftlockCtl = nil
local forceFacing = false
local pausedGyros = {}
local overwrites = { render = 0, stepped = 0, heartbeat = 0 }
local jumped = false
local savedJump = nil
local GameSettings = nil
pcall(function()
GameSettings = UserSettings():GetService("UserGameSettings")
end)
local aimStart = 0
local heldLook = nil
local savedAutoRotate = true
local ovalU, ovalV = Vector3.new(0, 0, 1), Vector3.new(1, 0, 0)
local ovalA, ovalB = 6, 3.6
local ovalPhi = 0
local touchId = 0
local connections = {}
local gui, window, pill = nil, nil, nil
local statusLabel, statsLabel, toggleButton, statusDot, pillStroke
local refreshers = {}
local function flat(v)
return Vector3.new(v.X, 0, v.Z)
end
local function smoothstep(x)
x = math.clamp(x, 0, 1)
return x * x * (3 - 2 * x)
end
local function turnToward(current, desired, maxAngle)
local dot = math.clamp(current.X * desired.X + current.Z * desired.Z, -1, 1)
if math.acos(dot) <= maxAngle then
return desired
end
local sign = (current.Z * desired.X - current.X * desired.Z) >= 0 and 1 or -1
local theta = sign * maxAngle
local c, s = math.cos(theta), math.sin(theta)
return Vector3.new(current.X * c + current.Z * s, 0, -current.X * s + current.Z * c)
end
local function perimeterPerA(aspect)
return math.pi * (3 * (1 + aspect) - math.sqrt((3 + aspect) * (1 + 3 * aspect)))
end
local function ovalPoint(enemyFlat, u, v, a, b, phi)
return enemyFlat + u * (a - a * math.cos(phi)) + v * (b * math.sin(phi))
end
local function snap(value, spec)
value = math.clamp(value, spec.min, spec.max)
local scale = 10 ^ spec.dec
return math.floor(value * scale + 0.5) / scale
end
local canSave = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function" and HttpService ~= nil
local function saveConfig()
if not canSave then
return
end
local out = {}
for _, spec in ipairs(SCHEMA) do
if spec.key then
out[spec.key] = CONFIG[spec.key]
end
end
pcall(function()
writefile(CONFIG_FILE, HttpService:JSONEncode(out))
end)
end
--END--PART 2/6
local saveToken = 0
local function scheduleSave()
saveToken = saveToken + 1
local token = saveToken
task.delay(0.6, function()
if token == saveToken then
saveConfig()
end
end)
end
local function loadConfig()
if not canSave then
return
end
local okRead, raw = pcall(function()
if isfile(CONFIG_FILE) then
return readfile(CONFIG_FILE)
end
return nil
end)
if not okRead or not raw then
return
end
local okDecode, data = pcall(function()
return HttpService:JSONDecode(raw)
end)
if not okDecode or type(data) ~= "table" then
return
end
for _, spec in ipairs(SCHEMA) do
local value = spec.key and data[spec.key]
if value ~= nil then
if spec.kind == "bool" then
if type(value) == "boolean" then
CONFIG[spec.key] = value
end
elseif spec.kind == "side" then
if value == 1 or value == -1 then
CONFIG[spec.key] = value
end
elseif spec.kind == nil or spec.kind == "number" then
if type(value) == "number" and value == value then
CONFIG[spec.key] = snap(value, spec)
end
end
end
end
end
local function setStatus(text)
if statusLabel then
statusLabel.Text = text
end
print("[AutoLoopDash] " .. text)
end
local function setStats(text)
if statsLabel then
statsLabel.Text = text
end
end
local function getRoot(model)
return model and model:FindFirstChild("HumanoidRootPart")
end
local function getHumanoid()
local character = localPlayer.Character
return character and character:FindFirstChildOfClass("Humanoid")
end
local function characterIsAlive()
if not CONFIG.REQUIRE_ALIVE then
return true
end
local humanoid = getHumanoid()
return humanoid ~= nil and humanoid.Health > 0
end
local function fireDash()
local character = localPlayer.Character
local remote = character and character:FindFirstChild("Communicate")
if not remote then
return false
end
return (pcall(function()
remote:FireServer({ Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress" })
end))
end
local function dashLength()
if dashTrack and dashTrack.Length > 0 then
return dashTrack.Length
end
return CONFIG.FALLBACK_DASH_TIME
end
local function dashProgress(sinceDash)
if dashTrack and dashTrack.Length > 0 then
return math.clamp(dashTrack.TimePosition / dashTrack.Length, 0, 1)
end
return math.clamp(sinceDash / CONFIG.FALLBACK_DASH_TIME, 0, 1)
end
local function restoreJump()
if not savedJump then
return
end
local saved = savedJump
savedJump = nil
local humanoid = getHumanoid()
if humanoid then
pcall(function()
humanoid.JumpPower = saved.power
humanoid.UseJumpPower = saved.use
end)
end
end
local function doJump()
jumped = true
local humanoid = getHumanoid()
if not humanoid then
return
end
savedJump = { use = humanoid.UseJumpPower, power = humanoid.JumpPower }
pcall(function()
humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
humanoid.UseJumpPower = true
humanoid.JumpPower = CONFIG.JUMP_POWER
humanoid.Jump = true
humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
end)
task.delay(0.06, function()
local character = localPlayer.Character
local root = character and character:FindFirstChild("HumanoidRootPart")
if not root then
return
end
local velocity = root.AssemblyLinearVelocity
if velocity.Y < CONFIG.JUMP_POWER * 0.5 then
root.AssemblyLinearVelocity = Vector3.new(velocity.X, CONFIG.JUMP_POWER, velocity.Z)
print(("[AutoLoopDash] jump: humanoid jump had no effect (vertical speed %.1f), set vertical speed to %d"):format(velocity.Y, CONFIG.JUMP_POWER))
else
print(("[AutoLoopDash] jump: humanoid jump worked, vertical speed %.1f"):format(velocity.Y))
end
end)
task.delay(0.2, restoreJump)
end
local function pauseGyros()
table.clear(pausedGyros)
local found = {}
local character = localPlayer.Character
if not character then
return found
end
for _, object in ipairs(character:GetDescendants()) do
local property, value
if object:IsA("BodyGyro") then
property, value = "MaxTorque", Vector3.zero
elseif object:IsA("AlignOrientation") then
property, value = "Enabled", false
end
if property then
table.insert(found, object.Name .. ":" .. object.ClassName)
if CONFIG.KILL_GYROS then
local ok, old = pcall(function()
return object[property]
end)
if ok then
table.insert(pausedGyros, { object = object, property = property, old = old })
pcall(function()
object[property] = value
end)
end
end
end
end
return found
end
local function restoreGyros()
for _, entry in ipairs(pausedGyros) do
pcall(function()
entry.object[entry.property] = entry.old
end)
end
table.clear(pausedGyros)
end
local function facingDrift(root)
if not heldLook then
return 0
end
local look = flat(root.CFrame.LookVector)
if look.Magnitude < 0.01 then
return 0
end
return math.acos(math.clamp(look.Unit:Dot(heldLook), -1, 1))
end
local function getMouseLockController()
local ok, controller = pcall(function()
local scripts = localPlayer:FindFirstChild("PlayerScripts")
local module = scripts and scripts:FindFirstChild("PlayerModule")
if not module then
return nil
end
return require(module):GetCameras().activeMouseLockController
end)
if ok then
return controller
end
return nil
end
local function unshiftlock()
local controller = getMouseLockController()
if not (controller and controller.GetIsMouseLocked and controller.OnMouseLockToggled) then
return "unknown"
end
local ok, locked = pcall(controller.GetIsMouseLocked, controller)
if not ok then
return "unknown"
end
if locked then
pcall(controller.OnMouseLockToggled, controller)
shiftlockCtl = controller
return "toggled"
end
return "off"
end
local function relockShiftlock()
local controller = shiftlockCtl
shiftlockCtl = nil
if not controller then
return
end
local ok, locked = pcall(controller.GetIsMouseLocked, controller)
if ok and not locked then
pcall(controller.OnMouseLockToggled, controller)
end
end
local function startSteering(root, enemyRoot, sinceDash)
aiming = true
overwrites.render, overwrites.stepped, overwrites.heartbeat = 0, 0, 0
local humanoidNow = getHumanoid()
if humanoidNow then
savedAutoRotate = humanoidNow.AutoRotate
end
local rotationBefore = nil
if GameSettings then
pcall(function()
rotationBefore = GameSettings.RotationType
end)
end
local mode = "unknown"
if CONFIG.UNSHIFTLOCK then
mode = unshiftlock()
end
forceFacing = CONFIG.SHIFTLOCK_FIX and mode ~= "toggled"
if forceFacing then
savedRotation = rotationBefore
end
local gyros = CONFIG.SHIFTLOCK_FIX and pauseGyros() or {}
print(("[AutoLoopDash] aim start: shiftlock=%s forcedFacing=%s rotationType=%s autoRotate=%s mouseBehavior=%s turn-objects=[%s]")
:format(mode, tostring(forceFacing), tostring(rotationBefore), tostring(savedAutoRotate), tostring(UserInputService and UserInputService.MouseBehavior), table.concat(gyros, ", ")))
if CONFIG.DISABLE_AUTOROTATE or CONFIG.SHIFTLOCK_FIX then
if humanoidNow then
humanoidNow.AutoRotate = false
end
end
local offset = flat(root.Position - enemyRoot.Position)
local look = flat(root.CFrame.LookVector)
local outward
if offset.Magnitude > 0.5 then
outward = offset.Unit
elseif look.Magnitude > 0.01 then
outward = -look.Unit
else
outward = Vector3.new(0, 0, -1)
end
ovalU = outward
ovalV = Vector3.new(-outward.Z, 0, outward.X) * CONFIG.OVAL_DIRECTION
ovalPhi = 0
local speed = flat(root.AssemblyLinearVelocity).Magnitude
local remaining = dashLength() - sinceDash
if CONFIG.AIM_DURATION > 0 then
remaining = math.min(remaining, CONFIG.AIM_DURATION)
end
aimStart = os.clock()
heldLook = nil
local length = CONFIG.OVAL_LENGTH
if length <= 0 then
if speed >= MIN_MEASURE_SPEED and remaining > 0 then
local travel = speed * remaining * CONFIG.OVAL_FILL
ovalA = travel / perimeterPerA(CONFIG.OVAL_ASPECT)
else
ovalA = CONFIG.OVAL_FALLBACK_LENGTH / 2
end
else
ovalA = length / 2
end
ovalB = ovalA * CONFIG.OVAL_ASPECT
setStats(("Speed %.0f studs/s  |  oval reach %.1f studs, width %.1f  |  dash left %.2fs")
:format(speed, ovalA * 2, ovalB, remaining))
print(("[AutoLoopDash] oval: reach=%.1f studs, width=%.1f studs, speed=%.1f, dash time left=%.2f")
:format(ovalA * 2, ovalB, speed, remaining))
end
--END--PART 3/6
local function releaseSteering()
if not aiming then
return
end
aiming = false
heldLook = nil
forceFacing = false
relockShiftlock()
if savedRotation and GameSettings then
pcall(function()
GameSettings.RotationType = savedRotation
end)
end
savedRotation = nil
restoreGyros()
print(("[AutoLoopDash] aim end: facing was overwritten by something else in render=%d stepped=%d heartbeat=%d frames")
:format(overwrites.render, overwrites.stepped, overwrites.heartbeat))
if CONFIG.DISABLE_AUTOROTATE or CONFIG.SHIFTLOCK_FIX then
local humanoid = getHumanoid()
if humanoid then
humanoid.AutoRotate = savedAutoRotate
end
end
end
local function steer(root, enemyRoot, dt, progress)
if not (dt > 0) then
return
end
local position = root.Position
if facingDrift(root) > math.rad(3) then
overwrites.heartbeat = overwrites.heartbeat + 1
end
local here = flat(position)
local enemyFlat = flat(enemyRoot.Position)
local bestPhi, bestDistance = ovalPhi, math.huge
for i = 0, PHI_STEPS do
local phi = ovalPhi + PHI_WINDOW * i / PHI_STEPS
if phi > TWO_PI then
break
end
local distance = (ovalPoint(enemyFlat, ovalU, ovalV, ovalA, ovalB, phi) - here).Magnitude
if distance < bestDistance then
bestPhi, bestDistance = phi, distance
end
end
ovalPhi = bestPhi
local aheadPhi = math.min(ovalPhi + CONFIG.LOOKAHEAD / math.max(CONFIG.ACCURACY, 0.05), TWO_PI)
local toOval = ovalPoint(enemyFlat, ovalU, ovalV, ovalA, ovalB, aheadPhi) - here
local toEnemy = enemyFlat - here
local blend = smoothstep((progress - CONFIG.RETURN_FROM) / CONFIG.RETURN_RAMP)
local desired = Vector3.zero
if toOval.Magnitude > 0.05 then
desired = desired + toOval.Unit * (1 - blend)
end
if toEnemy.Magnitude > 0.05 then
desired = desired + toEnemy.Unit * blend
end
if desired.Magnitude < 0.01 then
return
end
local look = flat(root.CFrame.LookVector)
if look.Magnitude < 0.01 then
look = desired
end
local newLook = turnToward(look.Unit, desired.Unit, math.rad(CONFIG.MAX_TURN_DEG) * dt)
heldLook = newLook
root.CFrame = CFrame.lookAt(position, position + newLook)
end
local RENDER_NAME = "AutoLoopDashFacing"
local function applyHeldFacing(phase)
if not (aiming and heldLook and forceFacing) then
return
end
if GameSettings then
pcall(function()
GameSettings.RotationType = Enum.RotationType.MovementOnly
end)
end
local root = getRoot(localPlayer.Character)
if not root then
return
end
if facingDrift(root) > math.rad(3) then
overwrites[phase] = overwrites[phase] + 1
end
local position = root.Position
root.CFrame = CFrame.lookAt(position, position + heldLook)
end
local function guiCenter(target)
local inset = Vector2.zero
if GuiService then
inset = GuiService:GetGuiInset()
local screenGui = target:FindFirstAncestorWhichIsA("ScreenGui")
if screenGui and screenGui.IgnoreGuiInset then
inset = Vector2.zero
end
end
return target.AbsolutePosition + target.AbsoluteSize / 2 + inset
end
local function tapByTouch(target)
if not VirtualInputManager then
return false
end
local p = guiCenter(target)
touchId = touchId + 1
local id = touchId
local ok = pcall(function()
VirtualInputManager:SendTouchEvent(id, Enum.UserInputState.Begin.Value, p.X, p.Y)
end)
if not ok then
return false
end
task.delay(CONFIG.TAP_HOLD, function()
pcall(function()
VirtualInputManager:SendTouchEvent(id, Enum.UserInputState.End.Value, p.X, p.Y)
end)
end)
return true
end
local function tapByFire(target)
if not firesignal or not target:IsA("GuiButton") then
return false
end
for _, signalName in ipairs({ "MouseButton1Down", "MouseButton1Click", "MouseButton1Up", "Activated" }) do
pcall(function()
firesignal(target[signalName])
end)
end
return true
end
local function tapTarget(target, label)
if not target or not target:IsDescendantOf(game) then
return false, "The M1 button is gone. Pick it again in Config."
end
local touchOk = tapByTouch(target)
local fireOk = tapByFire(target)
print(("[AutoLoopDash] tap %s: touch=%s fire=%s"):format(label or "?", tostring(touchOk), tostring(fireOk)))
if touchOk or fireOk then
return true
end
return false, "This executor cannot tap buttons (no touch input, no firesignal)."
end
local function render()
local color = enabled and THEME.on or THEME.off
if picking then
color = THEME.warn
end
if toggleButton then
toggleButton.Text = enabled and "ON" or "OFF"
toggleButton.BackgroundColor3 = color
end
if statusDot then
statusDot.BackgroundColor3 = color
end
if pillStroke then
pillStroke.Color = color
end
for _, refresh in ipairs(refreshers) do
refresh()
end
end
local function failCombo(text)
state = "idle"
targetModel = nil
dashTrack = nil
releaseSteering()
restoreJump()
setStatus(text)
end
local function setEnabled(value)
enabled = value
failCombo(value and "Armed. Do your mini uppercut." or "Stopped.")
render()
end
local function onToggle()
setEnabled(not enabled)
end
local function insideUi(position)
for _, object in ipairs({ window, pill }) do
if object and object.Visible then
local p, s = object.AbsolutePosition, object.AbsoluteSize
if position.X >= p.X and position.X <= p.X + s.X and position.Y >= p.Y and position.Y <= p.Y + s.Y then
return true
end
end
end
return false
end
local function pickM1At(position)
local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
if not playerGui then
setStatus("No PlayerGui found.")
return
end
local ok, objects = pcall(function()
return playerGui:GetGuiObjectsAtPosition(position.X, position.Y)
end)
if not ok or #objects == 0 then
setStatus("Nothing under that tap. Tap your M1 button again.")
return
end
local chosen = nil
for _, object in ipairs(objects) do
if not (gui and object:IsDescendantOf(gui)) then
if object:IsA("GuiButton") then
chosen = object
break
end
chosen = chosen or object
end
end
if not chosen then
return
end
print("[AutoLoopDash] picked m1: " .. chosen:GetFullName())
m1Target = chosen
picking = false
setStatus("M1 button set: " .. chosen.Name)
render()
end
local function findTarget(root)
local best, bestDistance = nil, CONFIG.MAX_TARGET_DISTANCE
for _, descendant in ipairs(workspace:GetDescendants()) do
if descendant:IsA("Humanoid") and descendant.Health > 0 then
local model = descendant.Parent
if model and model ~= localPlayer.Character then
local otherRoot = getRoot(model)
if otherRoot then
local distance = (otherRoot.Position - root.Position).Magnitude
if distance < bestDistance then
best, bestDistance = model, distance
end
end
end
end
end
return best
end
local function enterPending()
local root = getRoot(localPlayer.Character)
if not root then
return
end
local model = findTarget(root)
if not model then
setStatus("Uppercut seen, but no enemy within " .. CONFIG.MAX_TARGET_DISTANCE .. " studs.")
return
end
targetModel = model
state = "pending"
detectTime = os.clock()
setStatus("Uppercut seen. Target: " .. model.Name .. ". Dash in " .. CONFIG.DASH_DELAY .. "s.")
end
local function onTrack(track)
local animation = track.Animation
local rawId = animation and animation.AnimationId
local id = rawId and rawId:match("%d+")
if not id or not enabled then
return
end
if state == "idle" and UPPERCUT_IDS[id] then
enterPending()
elseif state == "dash" and DASH_IDS[id] and not dashTrack then
dashTrack = track
print(("[AutoLoopDash] dash animation seen, length %.2f"):format(track.Length))
end
end
local function hookCharacter(character)
aiming = false
local humanoid = character:WaitForChild("Humanoid", 10)
if not humanoid then
return
end
local animator = humanoid:FindFirstChildOfClass("Animator") or humanoid:WaitForChild("Animator", 5)
if not animator then
setStatus("No Animator found on your character.")
return
end
table.insert(connections, animator.AnimationPlayed:Connect(onTrack))
end
--END--PART 4/6
local function finishHit(reason)
local message = "Dash done (" .. reason .. "). Waiting for the next uppercut."
if CONFIG.AUTO_M1 then
if m1Target then
local ok, err = tapTarget(m1Target, "m1")
message = ok and ("Hit sent (" .. reason .. "). Waiting for the next uppercut.") or (err or message)
else
message = "Auto M1 is on but no M1 button is picked. Open Config and press Pick."
end
end
state = "idle"
targetModel = nil
dashTrack = nil
setStatus(message)
restoreJump()
task.delay(math.max(0, -CONFIG.SHIFTLOCK_BACK), releaseSteering)
end
local function stepCombo(dt)
local now = os.clock()
local root = getRoot(localPlayer.Character)
local enemyRoot = getRoot(targetModel)
local enemyHumanoid = targetModel and targetModel:FindFirstChildOfClass("Humanoid")
if not root or not enemyRoot or not enemyHumanoid or enemyHumanoid.Health <= 0 then
return failCombo("Target lost. Waiting for the next uppercut.")
end
if state == "pending" then
if now - detectTime >= CONFIG.DASH_DELAY then
state = "dash"
dashAt = now
dashTrack = nil
lastDebug = 0
aimStopped = false
jumped = false
local fired = fireDash()
setStatus(fired and "Dash fired. Steering in " .. CONFIG.STEER_DELAY .. "s." or "Communicate remote not found, no dash fired.")
end
return
end
local sinceDash = now - dashAt
local progress = dashProgress(sinceDash)
if CONFIG.JUMP_POWER > 0 and not jumped and sinceDash >= CONFIG.JUMP_DELAY then
doJump()
end
if sinceDash >= CONFIG.STEER_DELAY and not aimStopped then
if not aiming then
startSteering(root, enemyRoot, sinceDash)
setStatus("Steering on: oval macro.")
end
local aimProgress = progress
if CONFIG.AIM_DURATION > 0 then
aimProgress = math.clamp((now - aimStart) / CONFIG.AIM_DURATION, 0, 1)
end
steer(root, enemyRoot, dt, aimProgress)
if CONFIG.AIM_DURATION > 0 and now - aimStart >= CONFIG.AIM_DURATION then
aimStopped = true
setStatus("Aim time over. Facing held until the dash ends.")
end
end
if aiming and (CONFIG.DISABLE_AUTOROTATE or CONFIG.SHIFTLOCK_FIX) then
local humanoid = getHumanoid()
if humanoid and humanoid.AutoRotate then
humanoid.AutoRotate = false
end
end
if CONFIG.ABOVE_STOP and aiming and ovalPhi >= ABOVE_MIN_PHI then
local delta = enemyRoot.Position - root.Position
if delta.Y >= CONFIG.ABOVE_HEIGHT and flat(delta).Magnitude <= CONFIG.ABOVE_RADIUS then
aimStopped = true
releaseSteering()
setStatus("Enemy is above you. Aim off.")
end
end
if aiming and CONFIG.SHIFTLOCK_BACK > 0 then
local left = dashLength() - sinceDash
if dashTrack then
left = dashTrack.Length - dashTrack.TimePosition
end
if left <= CONFIG.HIT_LEAD + CONFIG.SHIFTLOCK_BACK then
aimStopped = true
releaseSteering()
end
end
if now - lastDebug >= CONFIG.DEBUG_INTERVAL then
lastDebug = now
local velocity = flat(root.AssemblyLinearVelocity)
local look = flat(root.CFrame.LookVector)
local headingOffset = -1
if velocity.Magnitude > 0.5 and look.Magnitude > 0.01 then
headingOffset = math.deg(math.acos(math.clamp(velocity.Unit:Dot(look.Unit), -1, 1)))
end
local toEnemy = flat(enemyRoot.Position - root.Position)
print(("[AutoLoopDash] dash t=%.2f p=%.2f steer=%s phi=%.2f speed=%.1f headingVsFacing=%.0f deg flatDistToEnemy=%.1f")
:format(sinceDash, progress, tostring(aiming), ovalPhi, velocity.Magnitude, headingOffset, toEnemy.Magnitude))
end
if dashTrack then
if not dashTrack.IsPlaying then
finishHit("dash ended")
elseif dashTrack.Length - dashTrack.TimePosition <= CONFIG.HIT_LEAD then
finishHit("dash ending")
end
elseif sinceDash >= CONFIG.FALLBACK_DASH_TIME then
finishHit("dash animation never seen, timer")
end
end
local function make(className, props, parent)
local instance = Instance.new(className)
for key, value in pairs(props) do
instance[key] = value
end
instance.Parent = parent
return instance
end
local function round(instance, radius)
make("UICorner", { CornerRadius = UDim.new(0, radius) }, instance)
end
local function outline(instance, color, transparency)
return make("UIStroke", {
Color = color or THEME.stroke,
Thickness = 1,
Transparency = transparency or 0,
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, instance)
end
local function tween(object, props)
if not TweenService then
for key, value in pairs(props) do
object[key] = value
end
return
end
pcall(function()
TweenService:Create(object, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end)
end
local function isPointerBegin(input)
return input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1
end
local function makeDraggable(handle, target, onTap)
local dragging, moved, dragStart, startPos = false, false, Vector3.zero, target.Position
handle.InputBegan:Connect(function(input)
if isPointerBegin(input) then
dragging, moved = true, false
dragStart = input.Position
startPos = target.Position
end
end)
table.insert(connections, UserInputService.InputChanged:Connect(function(input)
if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
local delta = input.Position - dragStart
if delta.Magnitude > 6 then
moved = true
end
if moved then
target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end
end
end))
table.insert(connections, UserInputService.InputEnded:Connect(function(input)
if dragging and isPointerBegin(input) then
dragging = false
if not moved and onTap then
onTap()
end
end
end))
end
local function makeLabel(parent, props)
local base = {
BackgroundTransparency = 1,
TextColor3 = THEME.text,
Font = Enum.Font.Gotham,
TextSize = 13,
TextXAlignment = Enum.TextXAlignment.Left,
}
for key, value in pairs(props) do
base[key] = value
end
return make("TextLabel", base, parent)
end
local layoutCounter = 0
local function nextOrder()
layoutCounter = layoutCounter + 1
return layoutCounter
end
local function makeCard(parent, height)
local card = make("Frame", {
Size = UDim2.new(1, 0, 0, height),
BackgroundColor3 = THEME.card,
BorderSizePixel = 0,
LayoutOrder = nextOrder(),
}, parent)
round(card, 10)
outline(card)
return card
end
local function addSection(parent, text)
local label = makeLabel(parent, {
Size = UDim2.new(1, 0, 0, 22),
Text = string.upper(text),
TextColor3 = THEME.sub,
Font = Enum.Font.GothamBold,
TextSize = 11,
LayoutOrder = nextOrder(),
})
make("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingTop = UDim.new(0, 6) }, label)
end
local function addRowText(card, spec)
makeLabel(card, {
Size = UDim2.new(1, -146, 0, 16),
Position = UDim2.fromOffset(12, 9),
Text = spec.label,
Font = Enum.Font.GothamMedium,
TextTruncate = Enum.TextTruncate.AtEnd,
})
return makeLabel(card, {
Size = UDim2.new(1, -146, 0, 26),
Position = UDim2.fromOffset(12, 26),
Text = spec.desc or "",
TextColor3 = THEME.sub,
TextSize = 11,
TextWrapped = true,
TextYAlignment = Enum.TextYAlignment.Top,
})
end
local function makeSmallButton(parent, text, size, position)
local button = make("TextButton", {
Size = size,
Position = position,
BackgroundColor3 = THEME.field,
Text = text,
TextColor3 = THEME.text,
Font = Enum.Font.GothamBold,
TextSize = 16,
AutoButtonColor = true,
}, parent)
round(button, 8)
outline(button)
return button
end
--END--PART 5/6
local function addNumberRow(parent, spec)
local card = makeCard(parent, 60)
addRowText(card, spec)
local minus = makeSmallButton(card, "-", UDim2.fromOffset(30, 32), UDim2.new(1, -134, 0.5, -16))
local box = make("TextBox", {
Size = UDim2.fromOffset(60, 32),
Position = UDim2.new(1, -100, 0.5, -16),
BackgroundColor3 = THEME.field,
TextColor3 = THEME.text,
Font = Enum.Font.GothamMedium,
TextSize = 13,
ClearTextOnFocus = false,
Text = "",
}, card)
round(box, 8)
outline(box)
local plus = makeSmallButton(card, "+", UDim2.fromOffset(30, 32), UDim2.new(1, -38, 0.5, -16))
local function show()
box.Text = string.format("%." .. spec.dec .. "f", CONFIG[spec.key])
end
local function apply(value)
CONFIG[spec.key] = snap(value, spec)
show()
scheduleSave()
end
minus.Activated:Connect(function()
apply(CONFIG[spec.key] - spec.step)
end)
plus.Activated:Connect(function()
apply(CONFIG[spec.key] + spec.step)
end)
box.FocusLost:Connect(function()
local typed = tonumber(box.Text)
if typed and typed == typed then
apply(typed)
else
show()
end
end)
show()
table.insert(refreshers, show)
end
local function addSwitchRow(parent, spec)
local card = makeCard(parent, 60)
addRowText(card, spec)
local track = make("TextButton", {
Size = UDim2.fromOffset(46, 26),
Position = UDim2.new(1, -58, 0.5, -13),
BackgroundColor3 = THEME.track,
Text = "",
AutoButtonColor = false,
}, card)
round(track, 13)
local knob = make("Frame", {
Size = UDim2.fromOffset(20, 20),
Position = UDim2.fromOffset(3, 3),
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
}, track)
round(knob, 10)
local function paint()
local on = CONFIG[spec.key]
tween(track, { BackgroundColor3 = on and THEME.accent or THEME.track })
tween(knob, { Position = on and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3) })
end
track.Activated:Connect(function()
CONFIG[spec.key] = not CONFIG[spec.key]
paint()
scheduleSave()
end)
paint()
table.insert(refreshers, paint)
end
local function addSideRow(parent, spec)
local card = makeCard(parent, 60)
addRowText(card, spec)
local buttons = {}
for index, side in ipairs({ { text = "A", value = 1 }, { text = "B", value = -1 } }) do
local button = make("TextButton", {
Size = UDim2.fromOffset(46, 32),
Position = UDim2.new(1, -104 + (index - 1) * 50, 0.5, -16),
BackgroundColor3 = THEME.field,
Text = side.text,
TextColor3 = THEME.text,
Font = Enum.Font.GothamBold,
TextSize = 14,
AutoButtonColor = false,
}, card)
round(button, 8)
outline(button)
button.Activated:Connect(function()
CONFIG[spec.key] = side.value
for _, entry in ipairs(buttons) do
entry.refresh()
end
scheduleSave()
end)
table.insert(buttons, {
refresh = function()
local active = CONFIG[spec.key] == side.value
button.BackgroundColor3 = active and THEME.accent or THEME.field
end,
})
end
local function paint()
for _, entry in ipairs(buttons) do
entry.refresh()
end
end
paint()
table.insert(refreshers, paint)
end
local function addM1Row(parent, spec)
local card = makeCard(parent, 60)
local descLabel = addRowText(card, spec)
local button = make("TextButton", {
Size = UDim2.fromOffset(84, 32),
Position = UDim2.new(1, -96, 0.5, -16),
BackgroundColor3 = THEME.field,
Text = "Pick",
TextColor3 = THEME.text,
Font = Enum.Font.GothamBold,
TextSize = 13,
AutoButtonColor = true,
}, card)
round(button, 8)
outline(button)
local function paint()
button.Text = picking and "Cancel" or "Pick"
button.BackgroundColor3 = picking and THEME.warn or THEME.field
button.TextColor3 = picking and Color3.fromRGB(20, 20, 20) or THEME.text
if descLabel then
if picking then
descLabel.Text = "Tap your M1 button now"
elseif m1Target and m1Target:IsDescendantOf(game) then
descLabel.Text = "Set: " .. m1Target.Name
else
descLabel.Text = spec.desc
end
end
end
button.Activated:Connect(function()
picking = not picking
setStatus(picking and "Tap your on-screen M1 button now." or "Pick cancelled.")
render()
end)
paint()
table.insert(refreshers, paint)
end
local function buildConfigPage(page)
local list = make("ScrollingFrame", {
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ScrollBarThickness = 3,
ScrollBarImageColor3 = THEME.track,
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
ScrollingDirection = Enum.ScrollingDirection.Y,
}, page)
make("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, list)
make("UIPadding", {
PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 14),
PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 12),
}, list)
for _, spec in ipairs(SCHEMA) do
if spec.section then
addSection(list, spec.section)
elseif spec.kind == "bool" then
addSwitchRow(list, spec)
elseif spec.kind == "side" then
addSideRow(list, spec)
elseif spec.kind == "m1" then
addM1Row(list, spec)
else
addNumberRow(list, spec)
end
end
local reset = make("TextButton", {
Size = UDim2.new(1, 0, 0, 40),
BackgroundColor3 = THEME.field,
Text = "Reset all to defaults",
TextColor3 = THEME.off,
Font = Enum.Font.GothamBold,
TextSize = 13,
LayoutOrder = nextOrder(),
}, list)
round(reset, 10)
outline(reset)
reset.Activated:Connect(function()
for key, value in pairs(DEFAULTS) do
CONFIG[key] = value
end
render()
scheduleSave()
setStatus("Config reset to defaults.")
end)
makeLabel(list, {
Size = UDim2.new(1, 0, 0, 30),
Text = canSave and "Changes apply instantly and are saved to " .. CONFIG_FILE .. "."
or "Changes apply instantly. This executor cannot save files, so they reset on re-run.",
TextColor3 = THEME.sub,
TextSize = 11,
TextWrapped = true,
TextYAlignment = Enum.TextYAlignment.Top,
LayoutOrder = nextOrder(),
})
end
local function buildMainPage(page)
local list = make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }, page)
make("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, list)
make("UIPadding", {
PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), PaddingTop = UDim.new(0, 8),
}, list)
toggleButton = make("TextButton", {
Size = UDim2.new(1, 0, 0, 56),
BackgroundColor3 = THEME.off,
Text = "OFF",
TextColor3 = Color3.new(1, 1, 1),
Font = Enum.Font.GothamBold,
TextSize = 20,
LayoutOrder = nextOrder(),
}, list)
round(toggleButton, 12)
toggleButton.Activated:Connect(onToggle)
end
--END--PART 6/6
local function buildUi()
local newGui = Instance.new("ScreenGui")
newGui.Name = "AutoLoopDashUI"
newGui.ResetOnSpawn = false
newGui.DisplayOrder = 999
local parented = false
local candidates = {
function() return gethui and gethui() end,
function() return game:GetService("CoreGui") end,
function() return localPlayer:FindFirstChildOfClass("PlayerGui") end,
}
for _, getParent in ipairs(candidates) do
local okGet, parent = pcall(getParent)
if okGet and parent then
local okSet = pcall(function()
newGui.Parent = parent
end)
if okSet and newGui.Parent then
parented = true
break
end
end
end
if not parented then
warn("[AutoLoopDash] Could not parent the UI anywhere.")
return nil
end
window = make("Frame", {
Size = UDim2.new(0, 300, 0.85, 0),
Position = UDim2.new(0, 16, 0, 24),
BackgroundColor3 = THEME.window,
BorderSizePixel = 0,
}, newGui)
round(window, 14)
outline(window)
make("UISizeConstraint", { MinSize = Vector2.new(260, 220), MaxSize = Vector2.new(300, 380) }, window)
local header = make("Frame", {
Size = UDim2.new(1, 0, 0, 46), BackgroundColor3 = THEME.header, BorderSizePixel = 0,
}, window)
round(header, 14)
make("Frame", {
Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 1, -14),
BackgroundColor3 = THEME.header, BorderSizePixel = 0,
}, header)
local dragArea = make("Frame", {
Size = UDim2.new(1, -52, 1, 0), BackgroundTransparency = 1,
}, header)
statusDot = make("Frame", {
Size = UDim2.fromOffset(10, 10), Position = UDim2.fromOffset(16, 18),
BackgroundColor3 = THEME.off, BorderSizePixel = 0,
}, dragArea)
round(statusDot, 5)
makeLabel(dragArea, {
Size = UDim2.new(1, -40, 0, 18), Position = UDim2.fromOffset(34, 6),
Text = "AutoLoopDash", Font = Enum.Font.GothamBold, TextSize = 15,
})
makeLabel(dragArea, {
Size = UDim2.new(1, -40, 0, 14), Position = UDim2.fromOffset(34, 25),
Text = "TSB oval macro  |  drag to move", TextColor3 = THEME.sub, TextSize = 10,
})
local minimize = make("TextButton", {
Size = UDim2.fromOffset(34, 34), Position = UDim2.new(1, -42, 0, 6),
BackgroundColor3 = THEME.field, Text = "-", TextColor3 = THEME.text,
Font = Enum.Font.GothamBold, TextSize = 20,
}, header)
round(minimize, 9)
outline(minimize)
local tabBar = make("Frame", {
Size = UDim2.new(1, -24, 0, 34), Position = UDim2.fromOffset(12, 54),
BackgroundColor3 = THEME.field, BorderSizePixel = 0,
}, window)
round(tabBar, 10)
outline(tabBar)
local pages = make("Frame", {
Size = UDim2.new(1, 0, 1, -96), Position = UDim2.fromOffset(0, 96),
BackgroundTransparency = 1, ClipsDescendants = true,
}, window)
local mainPage = make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }, pages)
local configPage = make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false }, pages)
local tabButtons = {}
local function showTab(name)
mainPage.Visible = name == "Main"
configPage.Visible = name == "Config"
for tabName, button in pairs(tabButtons) do
local active = tabName == name
button.BackgroundColor3 = active and THEME.accent or THEME.field
button.TextColor3 = active and Color3.new(1, 1, 1) or THEME.sub
end
end
for index, name in ipairs({ "Main", "Config" }) do
local button = make("TextButton", {
Size = UDim2.new(0.5, -4, 1, -8), Position = UDim2.new((index - 1) * 0.5, 4, 0, 4),
BackgroundColor3 = THEME.field, Text = name, TextColor3 = THEME.sub,
Font = Enum.Font.GothamBold, TextSize = 13, AutoButtonColor = false,
}, tabBar)
round(button, 8)
button.Activated:Connect(function()
showTab(name)
end)
tabButtons[name] = button
end
buildMainPage(mainPage)
buildConfigPage(configPage)
showTab("Main")
pill = make("TextButton", {
Size = UDim2.fromOffset(46, 46), Position = window.Position, BackgroundColor3 = THEME.window,
Text = "ALD", TextColor3 = THEME.text, Font = Enum.Font.GothamBold, TextSize = 12,
AutoButtonColor = false, Visible = false,
}, newGui)
round(pill, 23)
pillStroke = make("UIStroke", {
Color = THEME.off, Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, pill)
minimize.Activated:Connect(function()
pill.Position = window.Position
window.Visible = false
pill.Visible = true
end)
makeDraggable(dragArea, window)
makeDraggable(pill, pill, function()
window.Position = pill.Position
pill.Visible = false
window.Visible = true
end)
return newGui
end
local function start()
loadConfig()
gui = buildUi()
render()
table.insert(connections, UserInputService.InputBegan:Connect(function(input)
if picking and isPointerBegin(input) and not insideUi(input.Position) then
pickM1At(input.Position)
end
end))
pcall(function()
RunService:UnbindFromRenderStep(RENDER_NAME)
RunService:BindToRenderStep(RENDER_NAME, Enum.RenderPriority.Last.Value, function()
applyHeldFacing("render")
end)
end)
table.insert(connections, RunService.Stepped:Connect(function()
applyHeldFacing("stepped")
end))
table.insert(connections, RunService.Heartbeat:Connect(function(dt)
if enabled and state ~= "idle" then
if characterIsAlive() then
stepCombo(dt)
else
failCombo("You died. Waiting for the next uppercut.")
end
end
end))
table.insert(connections, localPlayer.CharacterAdded:Connect(function(character)
task.spawn(hookCharacter, character)
end))
if localPlayer.Character then
task.spawn(hookCharacter, localPlayer.Character)
end
end
env.AutoLoopDash = {
Destroy = function()
enabled = false
picking = false
state = "idle"
pcall(releaseSteering)
pcall(restoreJump)
pcall(function()
RunService:UnbindFromRenderStep(RENDER_NAME)
end)
for _, connection in ipairs(connections) do
connection:Disconnect()
end
table.clear(connections)
if gui then
gui:Destroy()
gui = nil
end
end,
}
local okStart, errStart = pcall(start)
if not okStart then
warn("[AutoLoopDash] failed to start: " .. tostring(errStart))
end
print("[AutoLoopDash] loaded.")
--END