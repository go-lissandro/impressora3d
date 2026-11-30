# Modelos-base de Natal (OpenSCAD)

Oito modelos de Natal: os três personalizáveis do [`PLANO-ARTES.md`](../../../PLANO-ARTES.md) e cinco da linha nas cores **vermelho, branco, preto e transparente** ([`ESTRATEGIA-NATAL.md`](../../../ESTRATEGIA-NATAL.md)). Você troca o nome, aperta um botão e exporta o STL. Todos foram testados no OpenSCAD 2021.01 com várias fontes e nomes com acento: saem numa peça só, sem suporte, e cabem na mesa de 220 × 220 mm.

| Arquivo | O que é | Prévia |
|---|---|---|
| [`enfeite-natal-nomes.scad`](enfeite-natal-nomes.scad) | Enfeite com o nome da família, os nomes e o ano. Formatos: **bola**, **placa** e **estrela** | ![Enfeite](previas/enfeite-bola.png) |
| [`chaveiro-nome.scad`](chaveiro-nome.scad) | Chaveiro com nome, de uma ou duas cores. Tem **modo lote** para encher a mesa com vários nomes | ![Chaveiros](previas/chaveiros-lote.png) |
| [`luminaria-nome.scad`](luminaria-nome.scad) | Luminária com nome: **letras**, **base** com fenda e espaço para fita de LED, e **tampa** | ![Luminária](previas/luminaria-montada.png) |
| [`arvore-luminosa.scad`](arvore-luminosa.scad) | Árvore em **PETG transparente** (modo vaso) sobre **base preta** com vela de LED | ![Árvore](previas/arvore-luminosa.png) |
| [`floco-de-neve.scad`](floco-de-neve.scad) | Floco de neve: cada "semente" gera um desenho. **Kit de 6** na mesma mesa | ![Flocos](previas/flocos-kit.png) |
| [`plaquinha-lugar.scad`](plaquinha-lugar.scad) | Plaquinha de lugar da ceia com nome e estrela, **em pé** sozinha. Modo lote | ![Plaquinha](previas/plaquinha-lugar.png) |
| [`marcador-taca.scad`](marcador-taca.scad) | Marcador de taça com nome: argola aberta que prende na haste. Modo lote | ![Marcadores](previas/marcador-taca.png) |
| [`arvore-encaixe.scad`](arvore-encaixe.scad) | **Árvore de montar:** duas placas com fenda que se encaixam em cruz, sem cola. Bolinhas vazadas, estrela e nome opcional no tronco | ![Árvore de encaixe](previas/arvore-encaixe.png) |
| [`gerar-chaveiros.sh`](gerar-chaveiros.sh) | Gera um STL de chaveiro para cada nome de uma lista | |

---

## 1. Preparar o computador (uma vez)

1. Instale o **OpenSCAD**: [openscad.org/downloads](https://openscad.org/downloads.html) (grátis).
2. Instale as fontes do **Google Fonts** (licença OFL: pode vender o produto). Baixe e instale no Windows ou no Mac:
   - [Pacifico](https://fonts.google.com/specimen/Pacifico) e [Lobster](https://fonts.google.com/specimen/Lobster): cursivas, as letras se ligam
   - [Poppins](https://fonts.google.com/specimen/Poppins): instale os pesos **Bold** e **Black**
   - [Fredoka](https://fonts.google.com/specimen/Fredoka): infantil
3. Feche e abra o OpenSCAD depois de instalar as fontes. **Se a fonte não estiver instalada, o OpenSCAD troca por outra sem avisar direito.** Confira na prévia se o nome saiu com a letra certa.

## 2. Usar a cada pedido

1. Abra o arquivo `.scad` no OpenSCAD.
2. Abra o painel **Customizer** (menu Window → Customizer, se não aparecer).
3. Troque o nome, a fonte e as medidas.
4. Aperte **F6** (renderizar). Leia as mensagens no console: elas avisam o tamanho das letras e em que altura trocar a cor.
5. Aperte **F7** e salve o STL como `data_cliente_produto.stl` (por exemplo, `2026-12-03_maria_luminaria-letras.stl`).
6. Abra no fatiador com o perfil **PETG Masterprint** ([`CONFIG-PETG-FATIADOR.md`](../../../CONFIG-PETG-FATIADOR.md)).

**Antes de imprimir, mande ao cliente um print da prévia** para aprovar o nome. Evita erro de ortografia e devolução.

---

## 3. Cada modelo

### Enfeite com os nomes da família

- **Três linhas de texto.** O tamanho da letra diminui sozinho quando o texto é longo, para caber no formato. O console avisa o tamanho final de cada linha: **abaixo de 4 mm, encurte o texto ou aumente o enfeite**.
- **Formatos:** `bola` (90 mm, com a tampinha onde passa a fita), `placa` (retângulo com aba) e `estrela`. A estrela tem pouco espaço: use só 2 linhas curtas (sobrenome e ano) e deixe a 3ª vazia.
- **Duas cores:** base de uma cor, texto e borda de outra. No fatiador, coloque uma pausa (ou troca de filamento) **na camada que começa em 3 mm**.
- **Material:** PETG transparente ou translúcido na base fica bonito contra a luz da árvore.
- **Tempo (estimativa):** cerca de 40 a 60 minutos na V3 KE. Confira no fatiador.

### Chaveiro com nome

- **Um nome:** troque `nome`. Fontes cursivas (Pacifico, Lobster) ficam mais bonitas no chaveiro.
- **Duas cores:** base de uma cor e nome de outra. Troque o filamento **na camada que começa em 2,6 mm**. Para uma cor só, deixe `altura_letras = 0`.
- **Lote na mesa:** ligue `lote` e edite a lista `nomes_lote` no arquivo (o Customizer não edita listas de texto). Se algum nome encostar no vizinho, aumente `largura_celula`.
- **Lote em arquivos separados** (Linux, Mac ou Git Bash no Windows): crie um `nomes.txt` com um nome por linha e rode:
  ```
  ./gerar-chaveiros.sh nomes.txt "Pacifico"
  ```
  Os STLs saem na pasta `stl-chaveiros/`.

### Luminária com nome

Exporte **três peças**, trocando `peca` no Customizer:

| Peça | Material | Como imprimir |
|---|---|---|
| `letras` | **PETG translúcido ou natural** (espalha a luz) | Deitada, sem suporte. Teste 100 % de preenchimento ou 2 paredes + giroide 15 %; o resultado da luz muda bastante |
| `base` | PETG opaco (preto ou branco) | **De cabeça para baixo** (a face com a fenda na mesa), sem suporte |
| `tampa` | PETG opaco | Deitada, com o canal da fita para cima |

- **As letras têm um fundo fino com o contorno do nome.** Ele une o pingo do "i", os acentos e as letras que não se tocam numa peça só, e também acende. Se algum pingo ou acento sair solto, aumente `raio_fundo`.
- **A barra embaixo do nome** une as letras e vira a aba que entra na fenda da base. Se a aba não entrar, aumente `folga` (0,35 → 0,5).
- **Tamanho:** o comprimento da base acompanha o nome. Medido com letra de 40 mm: "Lucas" dá 146 mm, "Gabriel" 190 mm e "Fernanda" 231 mm em Pacifico; a Poppins Black é cerca de 20 % mais larga. Na mesa de 220 mm cabem de 6 a 7 letras em Pacifico e 5 a 6 em Poppins Black.
  - **Girando a peça 45° no fatiador**, cabe uma base de até cerca de 270 mm.
  - Para nomes maiores, use letra de 30 a 35 mm (`tamanho_letra`).
- **Peças para comprar:** fita de LED **USB 5 V** de 8 a 10 mm de largura (branco quente ou RGB com controle), cortada no comprimento do canal da tampa.
- **Montagem:** cole a fita no canal da tampa com os LEDs para cima → passe o cabo pela abertura de trás → encaixe a tampa por baixo da base → encaixe as letras na fenda.
- **Tempo (estimativa):** letras de 1 a 2 horas, base de 1,5 a 3 horas (V3 KE), conforme o tamanho do nome. Confira no fatiador.

### Árvore luminosa

| Peça | Cor | Como imprimir |
|---|---|---|
| `arvore` | **Transparente** | **Modo vaso** (spiral vase) com **0 camadas de fundo**, para ficar aberta embaixo. Largura de linha 0,6 mm, bico 240–245 °C, ventoinha 30 %. Cerca de 16 g |
| `base` | **Preta** (ou vermelha) | Deitada, sem suporte, 15 % de preenchimento. Cerca de 40 g |

- **Vela de LED a pilha** do tipo tealight (cerca de 38 mm de diâmetro). Ela entra no rebaixo da base, e o furo de baixo serve para empurrar o botão.
- A árvore encaixa no sulco da base. Mude `altura`, `pontas`, `dobra` e `torcao` para criar variações (alta e fina, baixa e larga).

### Árvore de encaixe (de montar)

- As **duas placas** saem lado a lado na mesa (cerca de 203 × 153 mm), deitadas e sem suporte. Cerca de 37 g no total.
- **Montagem:** encaixe a placa com a fenda embaixo por cima da placa com a fenda em cima, em cruz. Testei a montagem no OpenSCAD: as placas não se sobrepõem.
- **Cores:** uma placa de cada cor fica bonita: **vermelho + branco** ou **preto + transparente**. Vende como "kit para montar", bom para presente de criança e para mesa de escritório.
- `texto` coloca um nome em relevo no tronco (troque a cor na camada de 3 mm para destacar). Se o encaixe ficar duro, aumente `folga` de 0,3 para 0,4.

### Floco de neve

- Troque `semente` para um desenho novo. Ligue `kit` para 6 flocos diferentes de uma vez (216 × 133 mm).
- **Transparente** brilha com as luzes da árvore; **branco** fica clássico. Cerca de 3 g cada.
- Braços com no mínimo 2,4 mm de largura para não quebrar.

### Plaquinha de lugar

- **Duas cores:** placa **vermelha** até 3 mm e **branco** a partir daí (nome, estrela e o alto do pé, que fica como neve).
- **Fica em pé** apoiada na faixa de baixo, com o pé virado para a frente.
- A estrela fica em cima do nome, presa por uma haste escondida atrás das letras. Lote de 6 nomes em 2 colunas (159 × 145 mm). Cerca de 12 a 18 g.

### Marcador de taça

- **Vermelho com nome branco** ou **transparente com nome vermelho**, troca na camada de 2,4 mm.
- **Meça a haste das taças** do cliente (normalmente de 6 a 9 mm) e ajuste `diametro_haste`. Imprima um e teste antes do lote. Cerca de 2 g cada.

---

## 4. Licença dos modelos

Estes arquivos foram feitos para este projeto: o design é seu, pode vender as peças. As fontes recomendadas são do Google Fonts, com licença OFL, que permite vender produtos feitos com elas.
