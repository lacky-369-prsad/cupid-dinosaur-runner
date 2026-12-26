function love.load()
  love.graphics.setDefaultFilter("nearest","nearest")
end
function love.draw()
  local screenW,screenH=love.graphics.getDimensions()
  local groundHeight=screenH*0.15
  local playerW=screenW*0.045
  local playerH=screenH*0.09
  local groundY=screenH-groundHeight
  local playerX=screenW*0.12
  local playerY=groundY-playerH

  love.graphics.clear(0.45,0.75,0.95)
  love.graphics.setColor(0.25,0.65,0.30)
  love.graphics.rectangle(
    "fill",
    0,
    groundY,
    screenW,
    groundHeight
  )
  love.graphics.setColor(1,1,1)

  love.graphics.rectangle(
    "fill",
    playerX,
    playerY,
    playerW,
    playerH
  )
  love.graphics.setColor(1,1,1)
end