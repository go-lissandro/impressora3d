# Estratégia de Natal: linha vermelho, branco, preto e transparente

Campanha de Natal com **só quatro cores de PETG Masterprint**: **vermelho, branco, preto e transparente**. Poucas cores deixam a vitrine com cara de coleção, o estoque de filamento é pequeno e as trocas na impressora diminuem. Parte de [`ESTRATEGIAS-DIVULGACAO-VENDA.md`](ESTRATEGIAS-DIVULGACAO-VENDA.md) e [`GIRO-SEM-ESTOQUE-PARADO.md`](GIRO-SEM-ESTOQUE-PARADO.md).

**Datas que mandam:** **15/12** é o último dia para pedidos que vão pelo correio. Até **23/12** vale a venda local (retirada e entrega em mãos). Depois, os mesmos modelos viram linha de **Réveillon** (branco, preto e transparente).

---

## 1. O papel de cada cor

| Cor | Onde entra | Por quê |
|---|---|---|
| **Vermelho** | Base das bolas de Natal, plaquinhas de lugar, marcadores de taça, árvore de encaixe | É a cor que diz "Natal" na foto |
| **Branco** | Nomes em relevo sobre o vermelho, flocos de neve, uma das placas da árvore de encaixe | Contraste forte e leitura fácil dos nomes |
| **Transparente** | Árvore luminosa, flocos de neve, letras da luminária com nome | Acende com LED e brilha com as luzes da árvore |
| **Preto** | Base da árvore luminosa e da luminária com nome | Esconde a luz por baixo e deixa o transparente em destaque. Combinado com vermelho, fica elegante para brinde de empresa |

**Combinações que vendem:** vermelho + branco (clássico, família), preto + transparente aceso (decoração, presente), preto + vermelho (empresas).

---

## 2. A linha de produtos

Todos os modelos estão em [`artes/modelos-base/natal/`](artes/modelos-base/natal/), testados no OpenSCAD (peça inteira, sem suporte, cabe na mesa).

| Produto | Cores | Modelo | Gramas | Preço sugerido |
|---|---|---|---|---|
| **Árvore luminosa** com vela de LED | Transparente + base preta | `arvore-luminosa.scad` | ~16 g + ~40 g | **R$ 49,90** |
| **Árvore de montar** (encaixe) | Vermelho + branco, ou preto + transparente | `arvore-encaixe.scad` | ~37 g | **R$ 29,90** |
| **Kit 4 bolas com os nomes da família** | Vermelho com nomes brancos | `enfeite-natal-nomes.scad` | ~22 g cada | **R$ 44,90** (planilha) |
| **Kit 6 flocos de neve** | Transparente ou branco | `floco-de-neve.scad` | ~3 g cada | **R$ 24,90** |
| **Kit 6 plaquinhas de lugar da ceia** | Vermelho com nome branco | `plaquinha-lugar.scad` | ~15 g cada | **R$ 49,90** |
| **Kit 6 marcadores de taça** | Vermelho com nome branco, ou transparente com nome vermelho | `marcador-taca.scad` | ~2 g cada | **R$ 29,90** |
| **Luminária com nome** | Letras transparentes + base preta | `luminaria-nome.scad` | ~80 g | **R$ 99,90** |
| **Chaveiro com nome** (amigo secreto) | Vermelho + branco | `chaveiro-nome.scad` | ~4 g | **R$ 12,90** cada · **R$ 79,90** o kit de 10 (planilha) |

**Como cheguei nos preços:** os gramas vêm do volume dos modelos (peças com preenchimento pesam menos que o volume sólido). Calculei o custo como na planilha (PETG a R$ 90/kg, máquina a ~R$ 0,72–0,82 por hora, 10 % de perda e embalagem) e apliquei pelo menos 3 vezes o custo. Na árvore luminosa e na luminária entram a vela ou a fita de LED: confira o preço que você paga. **Coloque os tempos reais do fatiador na planilha antes de publicar.**

### Kits que aumentam o ticket

| Kit | Conteúdo | Preço | Separado |
|---|---|---|---|
| **Kit Ceia** | 6 plaquinhas de lugar + 6 marcadores de taça com os mesmos nomes | **R$ 69,90** | R$ 79,80 |
| **Kit Árvore da Família** | 4 bolas com os nomes + 6 flocos | **R$ 59,90** | R$ 69,80 |
| **Mesa de Natal** | Árvore luminosa + Kit Ceia | **R$ 109,90** | R$ 119,80 |
| **Amigo secreto da firma** | 10 a 30 chaveiros com nome, ou árvores de montar com o nome da empresa no tronco | Por quantidade | — |

Os kits com **os mesmos nomes** em várias peças são o ponto forte: o cliente digita a lista da família uma vez e leva tudo combinando.

---

## 3. Produção sem perder tempo trocando filamento

- **Uma impressora por grupo de cor:**
  - **V3 KE:** transparente e preto (árvores luminosas em modo vaso, flocos, letras da luminária, bases pretas). É rápida e não precisa de troca no meio.
  - **S1 Pro:** vermelho + branco (bolas, plaquinhas, marcadores, chaveiros), com **pausa para troca de filamento** na camada indicada por cada modelo. No fatiador, adicione a pausa na barra de camadas.
- **Junte os pedidos do dia por cor** e encha a mesa com o modo lote (chaveiros, plaquinhas, marcadores).
- **Bases neutras com antecedência:** bases pretas da árvore luminosa e da luminária servem para qualquer pedido. Pode deixar de 3 a 5 prontas. O resto, só depois do pedido pago.

### Transparente: como sair transparente de verdade

- **Seque o rolo** (55–60 °C por 4 a 6 h). Umidade deixa o transparente leitoso.
- **Bico mais quente** (245–250 °C), **ventoinha baixa** (0 a 30 %) e **devagar** (20–30 mm/s na S1 Pro).
- **Menos interfaces = mais transparência:** modo vaso (árvore) ou 100 % de preenchimento (flocos e letras). Preenchimento parcial fica fosco por dentro.
- O acabamento das outras cores segue o [`ACABAMENTO-LISO.md`](ACABAMENTO-LISO.md).

### Quanto filamento comprar

| Cor | Rolos para começar | Rende mais ou menos |
|---|---|---|
| **Vermelho** | 2 | ~28 kits de 4 bolas (~70 g de vermelho por kit), ou ~33 kits de 6 plaquinhas (~60 g) |
| **Transparente** | 1 a 2 | ~120 árvores luminosas por rolo (~16 g cada, em modo vaso), ou ~28 letreiros de luminária (~35 g) |
| **Preto** | 1 | ~25 bases de árvore luminosa (~40 g) ou ~22 bases + tampas de luminária (~45 g) |
| **Branco** | 1 | Nomes de ~200 bolas ou plaquinhas (~4 g cada) + flocos (~3 g) |

As contas consideram o peso estimado dos modelos. Confira os gramas no fatiador.

Compre o próximo rolo quando o atual passar de 300 g. **Não estoque peças prontas** (regra do guia de giro).

---

## 4. Fotos e vídeos com as quatro cores

- **Fundo preto com luzinhas de Natal** desfocadas: vermelho, branco e transparente saltam na foto.
- **Árvore luminosa e luminária: sempre acesas, no escuro.**
- **Vídeo principal (TikTok, Reels e anúncio):** a árvore transparente subindo em modo vaso na impressora → coloca na base preta → apaga a luz → acende.
- **Vídeo do Kit Ceia:** mesa posta com as plaquinhas e os marcadores com os nomes da família.
- **Vídeo da árvore de montar:** as duas placas saindo da mesa e o encaixe em 3 segundos.
- Roteiros e fotos no [`PLANO-ARTES.md`](PLANO-ARTES.md).

---

## 5. Onde vender cada produto

| Produto | Canal principal | Por quê |
|---|---|---|
| Árvore luminosa, luminária | **TikTok Shop**, Instagram, Mercado Livre | Vídeo acendendo vende sozinho |
| Kits de nomes (bolas, Kit Ceia) | **Shopee**, Instagram, WhatsApp | Personalizado barato e pedido pelo chat |
| Árvore de montar, flocos | **Shopee**, feiras | Impulso, preço baixo |
| Amigo secreto e brindes | **WhatsApp e visita a empresas** | Pedido grande, com sinal |
| Tudo, depois de 15/12 | **Venda local:** WhatsApp, Instagram, grupos do bairro, Facebook Marketplace, feira de Natal | Sem prazo de correio |

**Lojas parceiras:** a árvore luminosa acesa no balcão de **floriculturas e lojas de presentes**, com QR Code para pedir. O Kit Ceia em **lojas de festa e papelarias**.

---

## 6. Cronograma

| Quando | O que fazer |
|---|---|
| **30/11 a 02/12** | Imprimir uma amostra de cada produto (árvore luminosa, árvore de montar, Kit Ceia, Kit Árvore da Família). Fotos e os 3 vídeos. Comprar velas de LED e os rolos |
| **03/12** | Publicar na Shopee, no Mercado Livre e no TikTok Shop, com "pedidos até 15/12 para chegar no Natal" |
| **03 a 08/12** | 1 vídeo por dia. Mensagem para 20 empresas oferecendo amigo secreto e árvore de montar com o nome da empresa. Visitar 3 floriculturas ou lojas de presentes com a árvore acesa |
| **09 a 15/12** | Pico de pedidos: produção por cor todos os dias. Últimos avisos de prazo nos stories e nos anúncios |
| **16 a 23/12** | Pausar os anúncios com envio. Divulgar "**entrega em mãos até 23/12**" na cidade (grupos do bairro, Instagram, Marketplace). Feira de Natal, se houver |
| **26 a 31/12** | **Réveillon** com as mesmas peças: plaquinhas e marcadores de taça em **branco, preto e transparente** ("Feliz 2027"), flocos transparentes. Pedir avaliação com foto a todos os clientes de Natal |

---

## 7. Modelos de montar e enfeites de outros designers (licença conferida)

Busca feita com o [Firecrawl](https://github.com/firecrawl/firecrawl) em 30/11/2026: 18 pesquisas, 68 modelos de Natal. **A licença de cada um foi lida na própria página do modelo.** Dos 68, **23 permitem vender a peça impressa** (21 com licença livre e 2 CC BY-ND), 44 são não comerciais (NC, Standard Digital File License, MakerWorld Exclusive) e 1 página não existe mais. Abaixo estão 20: um modelo aparece em dois sites, e tirei um que reproduz uma impressora de marca e outro com o ano de 2025 gravado.

**Antes de vender:** abra o link, tire um print do campo "License" com a data e dê o crédito no anúncio nos CC BY e CC BY-SA (ex.: "Design: 3D Printy, CC BY"). Nos **CC BY-ND**, venda o modelo **sem modificar**.

### De montar e quebra-cabeças

| Modelo | Licença | Cores sugeridas |
|---|---|---|
| [Flat-Pack Christmas Tree Card, slot-together (TrueGeometry)](https://www.printables.com/model/1874122-flat-pack-christmas-tree-card-slot-together) | ✅ CC BY | Vermelho ou branco: vai dentro de um cartão e a pessoa monta |
| [Christmas Tree Slide Together (Star Labs 3D)](https://www.printables.com/model/1519674-christmas-tree-slide-together) | ✅ CC BY | Vermelho + branco |
| [Print-in-Place Twisty Puzzle, Christmas Tree (3D Printy)](https://www.printables.com/model/346004-print-in-place-twisty-puzzle-christmas-tree) · [no Thingiverse](https://www.thingiverse.com/thing:5733628) | ✅ CC BY | Vermelho ou transparente. Print-in-place: teste a folga em PETG |
| [Christmas Tree Puzzle (printathreedee)](https://www.thingiverse.com/thing:6872787) | ✅ CC BY-SA | Vermelho + branco |
| [Christmas Tree Puzzle: 24 Challenges (heroltech)](https://www.thingiverse.com/thing:7439687) | ✅ CC BY-SA | Quatro cores: vira "jogo de Natal" para a família |
| [Easy Assemble Santa Sleigh, com acessórios (Blakesmakes3d)](https://www.printables.com/model/673141-easy-assemble-and-print-santa-sleigh-w-accessories) | ✅ CC0 | Trenó vermelho com detalhes brancos e pretos. Bom centro de mesa |

### Luminosos (vela de LED)

| Modelo | Licença | Cores sugeridas |
|---|---|---|
| [Christmas Village Houses, LED Tealight (tatutsa888)](https://www.printables.com/model/1892703-christmas-village-houses-led-tealight) | ✅ CC BY | Branco ou transparente, com a vela dentro. Vende em kit de 3 casinhas |
| [Snowflake LED Tealight Holder](https://www.printables.com/model/1855567-snowflake-led-tealight-holder-3d-printed-christmas) | ✅ CC BY-SA | Transparente ou branco |
| [Christmas Village Tea Light Candle Holder (Layer Forge)](https://www.printables.com/model/1879262-christmas-village-tea-light-candle-holder) | ✅ CC BY-ND (sem modificar) | Branco |

### Enfeites para a árvore

| Modelo | Licença | Cores sugeridas |
|---|---|---|
| [2 color ornaments (Carson H)](https://www.printables.com/model/676425-2-color-ornaments) | ✅ CC BY | **Vermelho + branco**, feito para duas cores |
| [Double-Cross Christmas Ornaments (Jakub Lattenberg)](https://www.printables.com/model/1510246-double-cross-christmas-ornaments) | ✅ CC BY | Vermelho, branco ou transparente |
| [Christmas ornament with surprise (jakublattenberg)](https://www.thingiverse.com/thing:6849692) | ✅ CC BY | Vermelho por fora |
| [Print in place Christmas ornaments (Nick Augustus)](https://www.printables.com/model/326967-print-in-place-christmas-ornaments) | ✅ CC0 | Qualquer das quatro |
| [Print-in-Place Pop-Up Box Ornament (Konstantin)](https://www.printables.com/model/327786-print-in-place-pop-up-box-ornament) | ✅ CC BY-SA | Vermelho ou preto, com um bilhete dentro |
| [Collapsible / Self-Inflating Christmas Ornament (hann)](https://www.printables.com/model/1504749-print-in-place-collapsible-self-inflating-christma) | ✅ GPL v3 | Transparente. Efeito "uau" no vídeo |
| [Christmas Spiral Snowman Ornament (Layer Forge)](https://www.printables.com/model/1879046-christmas-spiral-snowman-ornament) | ✅ CC BY-ND (sem modificar) | Branco |
| [Nativity Scene Ornament, presépio (3d_Fabrykator)](https://www.printables.com/model/1498789-nativity-scene-ornament) | ✅ CC BY-SA | Branco ou transparente. O presépio tem bastante procura no Brasil |

### Decoração e porta

| Modelo | Licença | Cores sugeridas |
|---|---|---|
| [Fully Customizable Christmas Tree Star Topper (Code and Make)](https://www.printables.com/model/245858-fully-customizable-christmas-tree-star-topper) | ✅ CC BY | Transparente ou vermelho. Personalizável |
| [Leaf Wreath door decoration (Naesil)](https://www.printables.com/model/1498911-leaf-wreath-door-decoration) | ✅ CC BY | Vermelho, ou branco com laço vermelho |
| [Christmas wreath hanger for the front door (Henry)](https://www.printables.com/model/680193-christmas-wreath-hanger-for-the-front-door) | ✅ CC0 | Preto ou branco. Gancho de porta para guirlanda |

**Peças print-in-place em PETG:** o PETG fecha folgas pequenas. Imprima uma unidade antes de anunciar e, se as partes grudarem, aumente o espaçamento no fatiador ou use a ventoinha a 50 %.
