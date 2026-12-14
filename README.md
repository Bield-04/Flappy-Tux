# Flappy Bolsonaro

Um jogo simples desenvolvido em Lua com o framework LÖVE (Love2D). O jogador controla um personagem que deve atravessar os obstáculos sem colidir com eles ou sair dos limites da tela.

## Requisitos

- LÖVE 11.x ou compatível
- Lua (incluído no LÖVE)

## Como executar

1. Instale o LÖVE: https://love2d.org/
2. Clone ou baixe este repositório.
3. Confira se a pasta `assets/` contém os arquivos necessários (veja abaixo).
4. Abra a pasta do projeto com o LÖVE, ou execute no terminal:

```bash
love .
```

## Controles

- **Espaço:** faz o personagem pular.
- **R:** reinicia após o fim do jogo.

## Arquivos necessários

```text
assets/
├── player.png
├── fundo.jpg
├── obstaculo.png
└── Bolsonaro funk (speed up,grave extremo)🇧🇷🇧🇷🇧🇷 22#flaviobolsonaro #funk.mp3
```

Os nomes dos arquivos devem corresponder exatamente aos caminhos usados no código. Certifique-se de ter autorização para distribuir qualquer áudio ou outro recurso incluído no repositório.

## Como funciona

O personagem é afetado pela gravidade e recebe um impulso para cima ao pressionar Espaço. O obstáculo se move da direita para a esquerda; quando sai da tela, reaparece à direita com o vão em uma altura aleatória. O jogo termina se o personagem tocar um obstáculo fora do vão ou ultrapassar os limites verticais da janela. Depois do fim, pressione **R** para reiniciar.

## Configurações principais

No início do arquivo Lua, os valores da tabela `player` controlam a posição inicial, gravidade, força do pulo e escala do personagem. A tabela `obstaculo` define posição, largura, altura do vão, centro vertical e velocidade.

## Estrutura sugerida

```text
seu-projeto/
├── main.lua
└── assets/
    ├── player.png
    ├── fundo.jpg
    ├── obstaculo.png
    └── arquivo-de-audio.mp3
```

Salve o código do jogo como `main.lua`. Para publicar no GitHub, adicione também um `README.md` com este conteúdo e inclua os recursos de `assets/` que você tem permissão para distribuir.

## Créditos e licença

Adicione aqui os créditos dos recursos gráficos e de áudio e defina uma licença para o projeto. Não inclua recursos de terceiros sem verificar os termos de uso e distribuição.
