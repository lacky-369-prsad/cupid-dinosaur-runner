local cupid=require("cupid")
local playerX
local playerY
local playerW
local playerH
local playerSpeedY=0
local gravity
local jumpSpeed

function love.load()
  love.graphics.setDefaultFilter("nearest","nearest")
  cupid.input.bind("jump",{"space","mouse:1"})
  screenW,screenH=love.graphics.getDimensions()
  groundHeight=screenH*0.15
  groundY=screenH-groundHeight
  playerW=screenW*0.045
  playerH=screenH*0.09
  playerX=screenW*0.12
  playerY=groundY-playerH
  gravity=screenH*2.5
  jumpSpeed=-screenH*1.1
end
function love.draw()

  love.graphics.clear(0.45,0.75,0.95)
  love.graphics.setColor(0.25,0.65,0.30)
  love.graphics.rectangle(
    "fill",
    0,
    groundY,
    screenW,
    groundHeight
  )
  love.graphics.setColor(0,0,0)
  love.graphics.print("PlayerY:"..tostring(playerY),10,10)
  love.graphics.print("GroundY:"..tostring(groundY-playerH),10,30)
  love.graphics.print("JumpSpeed:"..tostring(playerSpeedY),10,50)
  love.graphics.print("JumpButton:"..tostring(cupid.input.down("jump")),10,70)
  love.graphics.print("Actual Jump Speed:"..tostring(jumpSpeed),10,90)
  love.graphics.print("Current Speed:"..tostring(playerSpeedY),10,110)
  love.graphics.setColor(1,1,1)

  love.graphics.rectangle(
    "fill",
    playerX,
    playerY,
    playerW,
    playerH
  )
 love.graphics.setColor(0,0,0)
  
end
function love.update(dt)
  cupid.update(dt)
  
  if cupid.input.down("jump") and playerY>=groundY-playerH then
    playerSpeedY=jumpSpeed
  end 

 playerSpeedY=playerSpeedY+gravity*dt
  playerY=playerY+playerSpeedY*dt
  
 if playerY>=groundY-playerH then
    playerY=groundY-playerH
    playerSpeedY=0
  end
  
end

