local cupid=require("cupid")
local dinoX
local dinoY
local dinoW
local dinoH
local playerSprite

local playerSpeedY=0
local gravity
local jumpSpeed
local runTimer = 0
local runFrame = 1
local runFrame1
local runFrame2

local cactusW
local cactusH
local cactusX
local cactusY
local cactusSprite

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

local popupW
local popupH
local popupX
local popupY

local exitW
local exitH
local exitX
local exitY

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

local song
local soundEffect
local jumpSound

function love.load()
  love.graphics.setDefaultFilter("nearest","nearest")
  cupid.input.bind("jump",{"space"})
  screenW,screenH=love.graphics.getDimensions()
  groundHeight=screenH*0.15
  groundY=screenH-groundHeight
  dinoW=screenW*0.150
  dinoH=screenH*0.25
  dinoX=screenW*0.12
  dinoY=groundY-dinoH
  gravity=screenH*2.5
  jumpSpeed=-screenH*1.1

  cactusW=screenW*0.03
  cactusH=screenH*0.11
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
popupW = screenW * 0.75
popupH = screenH * 0.65
popupX = (screenW - popupW) / 3
popupY = (screenH - popupH) / 3
restartW = popupW * 0.70
restartH = screenH * 0.10
restartX = (screenW - restartW) / 3
restartY = popupY + popupH * 0.62

exitW = popupW * 0.70
exitH = screenH * 0.10
exitX = (screenW - exitW) / 3
exitY = popupY + popupH * 0.80

  for i=1, starCount do
    stars[i]={x=math.random(0,screenW),y=math.random(0,groundY-20),size=math.random(1,3)}
  end
for i=1,cloudCount do
    clouds[i] = {x=math.random(0,screenW),y=math.random(30,groundY*0.5),size=math.random(30,60)}
  end
for i=1,grassCount do
  grassPixels[i] = {x = math.random(0, screenW),y = groundY + math.random(1, 6)}
 end
playerSprite = love.graphics.newImage("sprites/sprite.png")
playerSprite:setFilter("nearest", "nearest")

  runFrame1 = love.graphics.newQuad(0, 0, 32, 32, 64, 32)

runFrame2 = love.graphics.newQuad(32, 0, 32, 32, 64, 32)

  cactusSprite = love.graphics.newImage("sprites/sprite-2.png")
cactusSprite:setFilter("nearest", "nearest")
song = love.audio.newSource("music/song.wav", "stream")
song:setLooping(true)
song:play()

soundEffect = love.audio.newSource("sfx/sound-effect.wav", "static")
  jumpSound = love.audio.newSource("sfx/sound-effect-2.wav", "static")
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
  love.graphics.circle("fill",stars[i].x,stars[i].y,stars[i].size)
    end
  end

if not isNight then
    love.graphics.setColor(1, 1, 1)

    for i = 1, cloudCount do

love.graphics.circle("fill",clouds[i].x,clouds[i].y,clouds[i].size * 0.3)

love.graphics.circle("fill",clouds[i].x + clouds[i].size * 0.3,clouds[i].y,clouds[i].size * 0.3)

 end
end
  love.graphics.setColor(0.1, 0.8, 0.2)

for i = 1, grassCount do
love.graphics.rectangle("fill",grassPixels[i].x,grassPixels[i].y,4,8)
end
 -- love.graphics.clear(0.45,0.75,0.95)
  love.graphics.setColor(0.25,0.65,0.30)
  love.graphics.rectangle("fill",0,groundY,screenW,groundHeight)
  love.graphics.setColor(0.20,0.55,0.20)
  love.graphics.rectangle("fill",0,groundY,screenW,8)
  for x=-16,screenW+32,16 do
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
  --love.graphics.print("PlayerY:"..tostring(playerY),10,10)
  --love.graphics.print("GroundY:"..tostring(groundY-playerH),10,30)
  --love.graphics.print("JumpSpeed:"..tostring(playerSpeedY),10,50)
  --love.graphics.print("JumpButton:"..tostring(cupid.input.down("jump")),10,70)
  --love.graphics.print("Actual Jump Speed:"..tostring(jumpSpeed),10,90)
  --love.graphics.print("Current Speed:"..tostring(playerSpeedY),10,110)
  love.graphics.setColor(1,1,1)

  local currentFrame = runFrame1

if runFrame == 2 then
    currentFrame = runFrame2
end

love.graphics.setColor(1, 1, 1)

love.graphics.draw(playerSprite,currentFrame,dinoX,dinoY,0,dinoW / 32,dinoH / 32)

-- Temporary hitbox
--love.graphics.setColor(1, 0, 0)
--love.graphics.rectangle("line",playerX + playerW * 0.25,playerY + playerH * 0.20,playerW * 0.50, pl11ayerH * 0.65)

love.graphics.setColor(1, 1, 1)
 love.graphics.setColor(0,0,0)

  love.graphics.setColor(1,1,1)
  love.graphics.draw(cactusSprite,cactusX,cactusY,0,cactusW/32,cactusH/32)
-- Cactus hitbox debug
--love.graphics.setColor(1, 0, 0)
--love.graphics.rectangle("line",cactusX,cactusY,cactusW,cactusH)

love.graphics.setColor(1, 1, 1)
  love.graphics.setColor(0,0,0)

  love.graphics.print("SCORE:"..math.floor(score),screenW-150,15)

  love.graphics.print("BEST: "..highScore,10,40)
love.graphics.setColor(0,0,0)
  --love.graphics.print("SPEED:"..string.format("%.2f",cactusSpeed),10,130)
--love.graphics.print( "MAX SPEED:"..string.format("%.2f",maxCactusSpeed),10,150)
 love.graphics.setColor(1,1,0)
  love.graphics.rectangle("fill",buttonX,buttonY,buttonW,buttonH)

  love.graphics.setColor(0.15,0.15,0.15)
  love.graphics.printf("JUMP",buttonX,buttonY+buttonH*0.3,buttonW,"center")
    
  love.graphics.printf("JUMP",buttonX,buttonY+buttonH*0.35,buttonW,"center")
if gameOver then

    -- Background dark karna
    love.graphics.setColor(0, 0, 0, 0.55)
    love.graphics.rectangle("fill", 0, 0, screenW, screenH)

    -- Purple transparent popup
    love.graphics.setColor(0.35, 0.10, 0.55, 0.88)
    love.graphics.rectangle("fill",popupX,popupY,popupW,popupH,15,15)

    -- Popup border
    love.graphics.setColor(0.8, 0.5, 1, 1)
    love.graphics.setLineWidth(3)
    love.graphics.rectangle("line",popupX,popupY,popupW, popupH,15,15)

    -- Game Over heading
    love.graphics.setColor(1, 1, 1)
    love.graphics.printf("GAME OVER",popupX,popupY + popupH * 0.10,popupW,"center")

    -- Score
    love.graphics.printf(
        "SCORE: " .. math.floor(score),popupX,popupY + popupH * 0.30,popupW,"center")

    -- High Score
    love.graphics.printf("HIGH SCORE: " .. highScore,popupX, popupY + popupH * 0.43,popupW,"center")

    -- Restart button
    love.graphics.setColor(0.15, 0.65, 0.30)
    love.graphics.rectangle("fill",restartX,restartY,restartW,restartH,8,8)

    love.graphics.setColor(1, 1, 1)
    love.graphics.printf("RESTART",restartX,restartY + restartH * 0.30,restartW,"center")

    -- Exit button
    love.graphics.setColor(0.75, 0.15, 0.20)
    love.graphics.rectangle(
        "fill",exitX,exitY,exitW,exitH, 8, 8)

    love.graphics.setColor(1, 1, 1)
    love.graphics.printf("EXIT",exitX,exitY + exitH * 0.30,exitW,"center")

  end
    love.graphics.setColor(1, 1, 1)
love.graphics.print("FPS: " .. love.timer.getFPS(),10,170)
end


function love.update(dt)
  cupid.update(dt)

  if dt>0.033 then
    dt=0.033
  end
if gameOver then
   return
end

  score=score+scoreSpeed*dt
  
  if cupid.input.pressed("jump") and dinoY>=groundY-dinoH then
    playerSpeedY=jumpSpeed
    jumpSound:clone():play()
  end 

 playerSpeedY=playerSpeedY+gravity*dt
  dinoY=dinoY+playerSpeedY*dt
  
 if dinoY>=groundY-dinoH then
    dinoY=groundY-dinoH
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

local hitboxX=dinoX+dinoW*0.24
local hitboxY=dinoY+dinoH*0.19

local hitboxW = dinoW * 0.50
local hitboxH = dinoH * 0.65

if hitboxX<cactusX+cactusW and
   hitboxX+hitboxW>cactusX and
   hitboxY<cactusY+cactusH and
   hitboxY+hitboxH>cactusY then

    gameOver = true
    soundEffect:clone():play()

    if score > highScore then
        highScore = math.floor(score)
    end
  end
  if score % 1000 >= 500 then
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
  if not gameOver and dinoY >= groundY - dinoH then
    runTimer = runTimer + dt

  if runTimer >= 0.15 then
    runFrame = runFrame + 1

  if runFrame > 2 then
     runFrame = 1
 end

     runTimer = 0
   end
  end
end
function love.keypressed(key)

  if gameOver and key=="r" then
    dinoY=groundY-dinoH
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
    if x >= exitX and
   x <= exitX + exitW and
   y >= exitY and
   y <= exitY + exitH then

    love.event.quit()
    return
    end
    if x>=restartX and
      x<=restartX+restartW and
      y>=restartY and
      y<=restartY+restartH then

      dinoY=groundY-dinoH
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

  if dinoY>=groundY-dinoH then
     playerSpeedY=jumpSpeed
      jumpSound:clone():play()
  end 
    end
  end
  end
function love.mousepressed(x, y, button)

    if gameOver and button == 1 then

        if x >= restartX and
           x <= restartX + restartW and
           y >= restartY and
           y <= restartY + restartH then

            dinoY = groundY - dinoH
            playerSpeedY = 0
            cactusX = screenW * 0.75
            cactusSpeed = screenW * 0.35
            score = 0
            isNight = false
            gameOver = false

        elseif x >= exitX and
               x <= exitX + exitW and
               y >= exitY and
               y <= exitY + exitH then

            love.event.quit()

        end
    end
end