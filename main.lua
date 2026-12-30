local cupid=require("cupid")
local playerX
local playerY
local playerW
local playerH

local playerSpeedY=0
local gravity
local jumpSpeed

local cactusW
local cactusH
local cactusX
local cactusY

local cactusSpeed
local maxCactusSpeed
local speedIncrease

local gameOver=false

local buttonW
local buttonH
local buttonX
local buttonY

local score=0
local scoreSpeed=10
local highScore = 0

local restartW
local restartH
local restartX
local restartY

local isNight=false
local stars = {}
local starCount = 40
local starTimer = 0

local clouds = {}
local cloudCount = 5
local cloudSpeed = 30

local grassPixels = {}
local grassCount = 35
local groundOffset = 0

function love.load()
  love.graphics.setDefaultFilter("nearest","nearest")
  cupid.input.bind("jump",{"space"})
  screenW,screenH=love.graphics.getDimensions()
  groundHeight=screenH*0.15
  groundY=screenH-groundHeight
  playerW=screenW*0.045
  playerH=screenH*0.09
  playerX=screenW*0.12
  playerY=groundY-playerH
  gravity=screenH*2.5
  jumpSpeed=-screenH*1.1

  cactusW=screenW*0.035
  cactusH=screenH*0.10
  cactusX=screenW*0.75
  cactusY=groundY-cactusH
  cactusSpeed=screenW*0.35
  maxCactusSpeed=screenW*0.60
  speedIncrease=screenW*0.01
 
  buttonW=screenW*0.18
  buttonH=screenH*0.12

  buttonX=screenW-buttonW-20
  buttonY=screenH-buttonH-20

  score=0
  isNight=false
  restartW=screenW*0.35
  restartH=screenH*0.12
  restartX=(screenW-restartW)/2
  restartY=screenH*0.55

  for i=1, starCount do
    stars[i]={
        x=math.random(0,screenW),
        y=math.random(0,groundY-20),
        size=math.random(1,3)
    }
  end
for i=1,cloudCount do
    clouds[i] = {
    x=math.random(0,screenW),
    y=math.random(30,groundY*0.5),
    size=math.random(30,60)
 }
  end
for i=1,grassCount do
  grassPixels[i] = {
  x = math.random(0, screenW),
  y = groundY + math.random(1, 6)
  }
 end

end
function love.draw()

  if isNight then
    love.graphics.clear(0.05, 0.05, 0.15)
  else
    love.graphics.clear(0.5, 0.8, 1)
    end

  if isNight then
    local brightness=0.5+math.abs(math.sin(starTimer*21))*0.5

    love.graphics.setColor(brightness,brightness,brightness)

for i = 1, starCount do
  love.graphics.circle(
     "fill",
      stars[i].x,
      stars[i].y,
      stars[i].size
  )
    end
  end

if not isNight then
    love.graphics.setColor(1, 1, 1)

    for i = 1, cloudCount do

love.graphics.circle(
    "fill",
    clouds[i].x,
    clouds[i].y,
    clouds[i].size * 0.3
  )

love.graphics.circle(
    "fill",
    clouds[i].x + clouds[i].size * 0.3,
    clouds[i].y,
    clouds[i].size * 0.3
  )

 end
end
  love.graphics.setColor(0.1, 0.8, 0.2)

for i = 1, grassCount do
love.graphics.rectangle(
   "fill",
  grassPixels[i].x,
  grassPixels[i].y,
  4,
  4
)
end
 -- love.graphics.clear(0.45,0.75,0.95)
  love.graphics.setColor(0.25,0.65,0.30)
  love.graphics.rectangle(
    "fill",
    0,
    groundY,
    screenW,
    groundHeight
  )
  love.graphics.setColor(0.20,0.55,0.20)
  love.graphics.rectangle("fill",0,groundY,screenW,8)
  for x=-16,screenW,16 do
    local pixelX=x-groundOffset
    love.graphics.setColor(0.15,0.40,0.15)
    love.graphics.rectangle("fill",pixelX,groundY+8,8,4
    )
    love.graphics.setColor(0.50,0.30,0.15)
    love.graphics.rectangle("fill",pixelX+8,groundY+16,8,8)
    
    love.graphics.setColor(0.25,0.12,0.08)
    love.graphics.rectangle("fill",pixelX,groundY+32,8,8)
  end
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

  love.graphics.setColor(0.10,0.45,0.15)
  love.graphics.rectangle(
   "fill",
    cactusX,
    cactusY,
    cactusW,
    cactusH
 )

  love.graphics.setColor(0,0,0)

  love.graphics.print(
    "SCORE:"..math.floor(score),
    screenW-150,
    15
  )

  love.graphics.print(
    "BEST: "..highScore,
    10,
    40
  )
love.graphics.setColor(0,0,0)
  love.graphics.print(
 "SPEED:"..string.format("%.2f",cactusSpeed),
    10,
    130
  )
love.graphics.print(
  "MAX SPEED:"..string.format("%.2f",maxCactusSpeed),
    10,
    150
)
 love.graphics.setColor(0.15,0.15,0.15)
  love.graphics.rectangle(
    "fill",
    buttonX,
    buttonY,
    buttonW,
    buttonH
  )

  love.graphics.setColor(1,1,1)
  love.graphics.printf(
    "JUMP"
,   buttonX,
    buttonY+buttonH*0.35,
    buttonW,
    "center"
 )
    
  love.graphics.printf(
   "JUMP",
    buttonX,
    buttonY+buttonH*0.35,
    buttonW,
    "center"
  )
if gameOver then
    love.graphics.setColor(1,0,0)
    love.graphics.printf(
    "GAME OVER",
      0,
      screenH*0.35,
      screenW,
      "center"
    ) 

    love.graphics.setColor(0.10,0.35,0.10)
    love.graphics.rectangle("fill",restartX,restartY,restartW,restartH)
    love.graphics.setColor(1,1,1)
    love.graphics.printf("RESTART",restartX,restartY+restartH*0.35,restartW,"center")
end
    
end
function love.update(dt)
  cupid.update(dt)
if gameOver then
   return
end

  score=score+scoreSpeed*dt
  
  if cupid.input.pressed("jump") and playerY>=groundY-playerH then
    playerSpeedY=jumpSpeed
  end 

 playerSpeedY=playerSpeedY+gravity*dt
  playerY=playerY+playerSpeedY*dt
  
 if playerY>=groundY-playerH then
    playerY=groundY-playerH
    playerSpeedY=0
  end
  
  cactusX=cactusX-cactusSpeed*dt

  if score>=300 and cactusSpeed<maxCactusSpeed then
    cactusSpeed=cactusSpeed+speedIncrease*dt
    
  if cactusSpeed>maxCactusSpeed then
      cactusSpeed=maxCactusSpeed
    end
  end

  if cactusX+cactusW<0 then
     cactusX=screenW+screenW*math.random(30,70)/100
  end

  if playerX<cactusX+cactusW and
    playerX+playerW>cactusX and
    playerY<cactusY+cactusH and
    playerY+playerH>cactusY then

    gameOver=true

    if score>highScore then
    highScore=math.floor(score)
    end
  end
  
  if score%1000>= 500 then
    isNight = true
else
    isNight = false
  end

  starTimer=starTimer+dt

  for i=1,cloudCount do
    clouds[i].x=clouds[i].x - cloudSpeed*dt

    if clouds[i].x<-clouds[i].size then
      clouds[i].x=screenW+clouds[i].size
      clouds[i].y=math.random(30,groundY * 0.5)
    end
  end
  groundOffset = groundOffset + cactusSpeed * dt

if groundOffset >= 16 then
    groundOffset = groundOffset - 16
  end
end
function love.keypressed(key)

  if gameOver and key=="r" then
    playerY=groundY-playerH
    playerSpeedY=0
    cactusX=screenW*0.75
    cactusSpeed=screenW*0.35
    score=0
    isNight=false
    gameOver=false
  end
end

function love.touchpressed(id,x,y)

  if gameOver then
    if x>=restartX and
      x<=restartX+restartW and
      y>=restartY and
      y<=restartY+restartH then

      playerY=groundY-playerH
      playerSpeedY=0
      cactusX=screenW*0.75
      cactusSpeed=screenW*0.35
      gameOver=false
      score=0
      isNight=false
    end
  else

  if x>=buttonX and
     x<=buttonX+buttonW and
     y>=buttonY and
     y<=buttonY+buttonH then

  if playerY>=groundY-playerH then
     playerSpeedY=jumpSpeed
  end 
    end
  end
  end
