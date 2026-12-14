local playerImage
local fundoImage
local obstaculoImage

local player = {
    x = 300,
    y = 280,
    vy = 0,
    gravidade = 1200,
    forcaPulo = 450,
    escala = 0.5
}

local obstaculo = {
    x = 700,
    largura = 70,
    vao = 180,
    centroY = 300,
    velocidade = 200
}

local gameOver = false

local function reiniciar()
    local _, altura = love.graphics.getDimensions()

    player.y = altura / 2
    player.vy = 0

    obstaculo.x = love.graphics.getWidth()
    obstaculo.centroY = altura / 2

    gameOver = false
end

function love.load()
    source = love.audio.newSource("assets/Bolsonaro funk (speed up,grave extremo)🇧🇷🇧🇷🇧🇷 22#flaviobolsonaro #funk.mp3", "stream")
    playerImage = love.graphics.newImage("assets/player.png")
    fundoImage = love.graphics.newImage("assets/fundo.jpg")
    obstaculoImage = love.graphics.newImage("assets/obstaculo.png")
end

function love.update(dt)
    if not source:isPlaying( ) then
		love.audio.play( source )
	end
    if gameOver then
        return
    end

    -- Gravidade e movimento vertical do player
    player.vy = player.vy + player.gravidade * dt
    player.y = player.y + player.vy * dt

    local larguraTela, alturaTela = love.graphics.getDimensions()

    -- Move o obstáculo para a esquerda
    obstaculo.x = obstaculo.x - obstaculo.velocidade * dt

    -- Reaparece à direita quando sai da tela
    if obstaculo.x + obstaculo.largura < 0 then
        obstaculo.x = larguraTela
        obstaculo.centroY = love.math.random(160, alturaTela - 160)
    end

    -- Tamanho do player depois da escala
    local playerLargura = playerImage:getWidth() * player.escala
    local playerAltura = playerImage:getHeight() * player.escala

    -- Limites do vão entre os obstáculos
    local vaoTopo = obstaculo.centroY - obstaculo.vao / 2
    local vaoBase = obstaculo.centroY + obstaculo.vao / 2

    -- Verifica colisão horizontal com o obstáculo
    local bateNaLateral =
        player.x + playerLargura > obstaculo.x and
        player.x < obstaculo.x + obstaculo.largura

    -- Verifica se o player está fora do vão
    local foraDoVao =
        player.y < vaoTopo or
        player.y + playerAltura > vaoBase

    -- Verifica se o player saiu dos limites da tela
    local bateuNaTela =
        player.y < 0 or
        player.y + playerAltura > alturaTela

    if (bateNaLateral and foraDoVao) or bateuNaTela then
        gameOver = true
    end
end

function love.keypressed(key)
    if key == "space" and not gameOver then
        player.vy = -player.forcaPulo
    elseif key == "r" and gameOver then
        reiniciar()
    end
end

function love.draw()
    local larguraTela, alturaTela = love.graphics.getDimensions()

    -- Desenha o fundo ajustado à janela
    local escalaFundoX = larguraTela / fundoImage:getWidth()
    local escalaFundoY = alturaTela / fundoImage:getHeight()

    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(fundoImage, 0, 0, 0, escalaFundoX, escalaFundoY)

    -- Calcula o espaço livre entre os obstáculos
    local vaoTopo = obstaculo.centroY - obstaculo.vao / 2
    local vaoBase = obstaculo.centroY + obstaculo.vao / 2

    local imagemLargura = obstaculoImage:getWidth()
    local imagemAltura = obstaculoImage:getHeight()

    local escalaObstaculoX = obstaculo.largura / imagemLargura

    -- Obstáculo de baixo
    local alturaBaixo = alturaTela - vaoBase
    if alturaBaixo > 0 then
        love.graphics.draw(
            obstaculoImage,
            obstaculo.x,
            vaoBase,
            0,
            escalaObstaculoX,
            alturaBaixo / imagemAltura
        )
    end

    -- Obstáculo de cima, virado de ponta-cabeça
    if vaoTopo > 0 then
        love.graphics.draw(
            obstaculoImage,
            obstaculo.x + obstaculo.largura / 2,
            vaoTopo / 2,
            math.pi,
            escalaObstaculoX,
            vaoTopo / imagemAltura,
            imagemLargura / 2,
            imagemAltura / 2
        )
    end

    -- Desenha o player
    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(
        playerImage,
        player.x,
        player.y,
        0,
        player.escala,
        player.escala
    )

    if gameOver then
        love.graphics.print("Game Over! Aperte R para reiniciar", 20, 20)
    end
end
