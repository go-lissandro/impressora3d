# Modelos-base de Natal (OpenSCAD)

Três modelos personalizáveis do [`PLANO-ARTES.md`](../../../PLANO-ARTES.md). Você troca o nome, aperta um botão e exporta o STL. Todos foram testados no OpenSCAD 2021.01 com várias fontes e nomes com acento: saem numa peça só, sem suporte, e cabem na mesa de 220 × 220 mm.

| Arquivo | O que é | Prévia |
|---|---|---|
| [`enfeite-natal-nomes.scad`](enfeite-natal-nomes.scad) | Enfeite com o nome da família, os nomes e o ano. Formatos: **bola**, **placa** e **estrela** | ![Enfeite](previas/enfeite-bola.png) |
| [`chaveiro-nome.scad`](chaveiro-nome.scad) | Chaveiro com nome, de uma ou duas cores. Tem **modo lote** para encher a mesa com vários nomes | ![Chaveiros](previas/chaveiros-lote.png) |
| [`luminaria-nome.scad`](luminaria-nome.scad) | Luminária com nome: **letras**, **base** com fenda e espaço para fita de LED, e **tampa** | ![Luminária](previas/luminaria-montada.png) |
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

---

## 4. Licença dos modelos

Estes arquivos foram feitos para este projeto: o design é seu, pode vender as peças. As fontes recomendadas são do Google Fonts, com licença OFL, que permite vender produtos feitos com elas.
