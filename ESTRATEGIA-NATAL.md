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

## 7. Modelos de montar de outros designers (licença conferida)

_Esta seção é preenchida com a busca feita pelo Firecrawl: só entram modelos cuja página permite vender a peça impressa._
