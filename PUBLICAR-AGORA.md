# Publicar agora: 8 anúncios sob encomenda (Mercado Livre e Shopee)

Pacote de 11/12/2026 para as **duas impressoras paradas**: anúncios que você publica hoje, sem estoque, e **só imprime depois que vender**. Cada anúncio já está organizado na ordem dos campos do formulário de cada marketplace. É só copiar e colar.

**Por que estes 8:** são personalizados (o produto chinês não concorre e você não pode ter estoque mesmo), saem em menos de 3 horas e **vendem o ano inteiro**. O Natal pelo correio acaba em 15/12, então não vale abrir anúncio de Natal agora: a linha de Natal fica para a venda local até 23/12 (veja [`ESTRATEGIA-NATAL.md`](ESTRATEGIA-NATAL.md)). Os marcadores de taça e as plaquinhas de lugar já pegam o **Réveillon**.

---

## Passo 0: use as impressoras paradas para as fotos (hoje)

Sem foto não dá para publicar, e **foto real vende mais que imagem de computador**. Imprima **uma amostra de cada** (com um nome de exemplo, tipo "Maria" ou "Lucas") enquanto as máquinas estão livres:

| Impressora | Amostras (fila sugerida) |
|---|---|
| **V3 KE** | Letras e base da luminária com nome · placa QR Code · 6 marcadores de taça · 3 plaquinhas pet |
| **S1 Pro** | 3 a 5 chaveiros com nome (duas cores) · topo de bolo "Lucas 7" · topo de bolo de casamento · 3 plaquinhas de lugar |

**Os STLs das amostras já estão prontos** em [`artes/amostras/`](artes/amostras/), com a fila de cada impressora e as alturas de troca de cor. Os modelos para os pedidos estão em [`artes/modelos-base/natal/`](artes/modelos-base/natal/) (luminária, chaveiro, marcador de taça, plaquinha de lugar) e [`artes/modelos-base/ano-todo/`](artes/modelos-base/ano-todo/) (topo de bolo, plaquinha pet, placa QR Code).

**Fotos de cada anúncio (mínimo 5):** 1) fundo branco, produto inteiro; 2) em uso; 3) na mão (mostra o tamanho); 4) close no nome; 5) cartela de cores. Luminária: foto e vídeo **acesa, no escuro**.

> Enquanto a amostra não fica pronta, dá para publicar com as prévias de [`artes/modelos-base/natal/previas/`](artes/modelos-base/natal/previas/) (luminária, chaveiros, marcadores e plaquinhas) e trocar pela foto real assim que imprimir.

---

## Configuração igual em todos os anúncios

### Mercado Livre

| Campo | O que colocar |
|---|---|
| Condição | Novo |
| Tipo de anúncio | **Clássico** para começar (taxa menor). Passe para Premium o que vender bem |
| Estoque | 10 (é estoque "virtual": você imprime ao vender) |
| **Prazo de disponibilidade / fabricação** | **2 dias** (o ML soma ao frete e mostra o prazo total ao comprador) |
| Garantia | Garantia do vendedor: 30 dias |
| Envio | Mercado Envios (coleta ou agência). Peso e medidas do pacote em cada anúncio |
| Descrição | Só texto, sem emojis (já está assim abaixo) |
| Personalização | Na descrição: "após a compra, envie o nome pelas mensagens do pedido" |

### Shopee

| Campo | O que colocar |
|---|---|
| Condição | Novo |
| Estoque | 10 por variação |
| **Pré-encomenda** | **Não** para os itens rápidos (postagem em até 2 dias úteis). Se precisar de mais prazo, marque **Sim** e coloque o menor prazo que a Shopee aceitar |
| Envio | Shopee Xpress / Correios, com peso e medidas abaixo |
| Chat | Ligue a mensagem automática: "Obrigado pela compra! Me envie aqui o nome que vai na peça. Te mando uma prévia para aprovar antes de produzir." |

> As regras de prazo e as taxas mudam: confira na Central do Vendedor de cada um e rode o preço na aba **Calculadora** da [`planilha-precos-impressao3d.xlsx`](planilha-precos-impressao3d.xlsx) antes de publicar. Nos itens abaixo de R$ 79 o Mercado Livre cobra taxa fixa por unidade, por isso quase tudo aqui é vendido em **kit**.

### Quando vender (rotina)

1. Chegou pedido → peça o nome no chat (ou nas mensagens do pedido no ML).
2. Gere o STL no OpenSCAD ou Tinkercad e **mande o print da prévia** para o cliente aprovar.
3. Junte os pedidos do dia por cor e imprima à noite (V3 KE para lotes, S1 Pro para duas cores e letras pequenas).
4. Embale e poste no dia seguinte. Peça avaliação com foto.

---

## 1. Luminária com nome (LED)

**Preço:** R$ 99,90 · **Impressora:** V3 KE (letras transparentes + base preta) · **Pacote:** 30 × 12 × 10 cm, 400 g

| | Título |
|---|---|
| **Mercado Livre** (60) | Luminária Personalizada Com Nome Led Usb Presente Decoração |
| **Shopee** (120) | Luminária Personalizada com Nome - LED USB Luz Quente - Presente Criativo para Quarto, Aniversário, Namorados e Empresa |

**Categoria sugerida:** Casa, Móveis e Decoração › Iluminação › Luminárias de mesa (ML) · Casa e Decoração › Iluminação (Shopee)

**Variações:** Cor da base (preta / branca) · Cor da luz (quente / branca)

**Ficha técnica:** Material PETG · Alimentação USB · Tipo de lâmpada LED · Personalizável: sim

**Descrição:**

```text
Luminária com o nome que você escolher. Acesa, as letras brilham por inteiro e viram o destaque do quarto, da sala ou do escritório.

O QUE VOCÊ RECEBE
- 1 luminária com o nome em letras translúcidas
- Base com fita de LED e cabo USB

COMO PERSONALIZAR
1. Após a compra, envie o nome (até 10 letras) pelas mensagens do pedido
2. Escolha a cor da base e da luz
3. Você recebe uma prévia para aprovar antes da produção

CARACTERÍSTICAS
- Material: PETG (mais resistente que o PLA, não amarela com o LED)
- Comprimento aprox.: 18 a 25 cm, conforme o tamanho do nome
- Alimentação USB: carregador de celular, notebook ou power bank
- LED de baixo consumo, não esquenta

PRAZO
Produção em até 2 dias úteis após a aprovação da prévia + envio.

IDEAL PARA
Quarto infantil, presente de aniversário, namorados, logo ou nome de empresa no balcão.
```

**Palavras-chave:** luminária personalizada, luminária com nome, letreiro luminoso, presente personalizado, luminária led usb, decoração quarto

---

## 2. Kit 10 chaveiros com nome

**Preço:** R$ 79,90 · **Impressora:** S1 Pro (duas cores, troca na camada de 2,6 mm) ou V3 KE em lote · **Pacote:** 20 × 15 × 4 cm, 150 g

| | Título |
|---|---|
| **Mercado Livre** | Kit 10 Chaveiros Personalizados Com Nome Lembrancinha Festa |
| **Shopee** | Kit 10 Chaveiros Personalizados com Nome - Lembrancinha de Aniversário, Festa, Formatura, Chá de Bebê e Empresa |

**Categoria sugerida:** Festas e Lembrancinhas › Lembrancinhas (ML) · Festas e Eventos › Lembrancinhas (Shopee)

**Variações:** Cor do fundo (vermelho / branco / preto / transparente) · Cor das letras · Kit 10 / 20 (crie anúncio separado para 20, 30 e 50)

**Descrição:**

```text
Lembrancinha que todo mundo usa: chaveiro com o nome de cada convidado, funcionário ou aluno.

O QUE VOCÊ RECEBE
- 10 chaveiros personalizados com argola de metal
- Um nome diferente em cada chaveiro ou o mesmo texto em todos

COMO PERSONALIZAR
1. Após a compra, envie a lista de nomes (até 12 letras cada) pelas mensagens do pedido
2. Escolha a cor do fundo e a cor das letras
3. Enviamos uma prévia para você aprovar

CARACTERÍSTICAS
- Material: PETG (resistente, não quebra no dia a dia)
- Tamanho aprox.: 6 x 2 cm (varia com o nome)
- Letras em relevo, duas cores

PRAZO
Produção em até 2 dias úteis após a aprovação + envio.

QUANTIDADES MAIORES
Fazemos kits de 20, 30, 50 e 100 unidades. Chame no chat.
```

**Palavras-chave:** chaveiro personalizado, chaveiro com nome, lembrancinha aniversário, lembrancinha formatura, chá de bebê, brinde empresa

---

## 3. Topo de bolo com nome e idade

**Preço:** R$ 37,90 · **Impressora:** S1 Pro (letras finas) · **Pacote:** 25 × 18 × 3 cm, 100 g

| | Título |
|---|---|
| **Mercado Livre** | Topo De Bolo Personalizado Nome E Idade Aniversário Topper |
| **Shopee** | Topo de Bolo Personalizado com Nome e Idade - Topper Aniversário Infantil e Adulto - Várias Cores e Fontes |

**Categoria sugerida:** Festas › Decoração de bolo / Toppers

**Variações:** Cor (vermelho / branco / preto / outras cores sob consulta) · Fonte (cursiva / bastão / infantil)

**Descrição:**

```text
O toque final do bolo: topo personalizado com o nome e a idade do aniversariante.

O QUE VOCÊ RECEBE
- 1 topo de bolo personalizado com hastes

COMO PERSONALIZAR
1. Envie pelas mensagens do pedido: nome, idade e, se quiser, uma frase curta ("Feliz 15 anos")
2. Escolha a cor e a fonte
3. Você aprova a prévia antes da produção

CARACTERÍSTICAS
- Material: PETG (leve e resistente, pode ser guardado de lembrança)
- Largura aprox.: 12 a 16 cm

PRAZO
Produção em 1 a 2 dias úteis após a aprovação + envio. Peça com pelo menos 7 dias de antecedência da festa.

USO
Decorativo. Envolva as hastes em papel-filme antes de colocar no bolo.
```

**Palavras-chave:** topo de bolo personalizado, topper aniversário, topo de bolo nome, topo de bolo infantil, topo de bolo 15 anos

---

## 4. Topo de bolo de casamento com nomes e data

**Preço:** R$ 49,90 · **Impressora:** S1 Pro · **Pacote:** 25 × 20 × 3 cm, 120 g

| | Título |
|---|---|
| **Mercado Livre** | Topo De Bolo Casamento Personalizado Nomes E Data Noivos 3d |
| **Shopee** | Topo de Bolo Casamento Personalizado com Nomes e Data - Noivado, Bodas, Mini Wedding e Casamento Civil |

**Variações:** Cor (branco / preto / vermelho) · Modelo (nomes + data / iniciais + coração)

**Descrição:**

```text
O detalhe que faz o bolo virar foto: topo de bolo com os nomes do casal e a data do grande dia.

O QUE VOCÊ RECEBE
- 1 topo de bolo personalizado com hastes para fixar no bolo

COMO PERSONALIZAR
1. Envie pelas mensagens do pedido: nomes (ou iniciais) e a data
2. Escolha a cor e o modelo
3. Você aprova a prévia antes da produção

CARACTERÍSTICAS
- Material: PETG
- Largura aprox.: 15 a 18 cm
- Leve: não afunda no bolo

PRAZO
Produção em até 2 dias úteis após a aprovação + envio. Peça com pelo menos 10 dias de antecedência.

USO
Decorativo. Envolva as hastes em papel-filme antes de espetar no bolo.
```

**Palavras-chave:** topo de bolo casamento, topper casamento, topo de bolo noivos, bodas, noivado, mini wedding

---

## 5. Kit 6 marcadores de taça com nome (Réveillon e festas)

**Preço:** R$ 29,90 · **Impressora:** V3 KE em lote · **Pacote:** 15 × 10 × 3 cm, 60 g

| | Título |
|---|---|
| **Mercado Livre** | Kit 6 Marcadores De Taça Personalizados Nome Festa Réveillon |
| **Shopee** | Kit 6 Marcadores de Taça Personalizados com Nome - Réveillon, Casamento, Chá e Confraternização |

**Variações:** Cor (vermelho com nome branco / transparente / preto) · Kit 6 / 12

**Descrição:**

```text
Cada um sabe qual é a sua taça. Marcadores com o nome de cada convidado para a ceia, o Réveillon, casamentos e festas.

O QUE VOCÊ RECEBE
- 6 marcadores de taça, cada um com um nome

COMO PERSONALIZAR
1. Envie os 6 nomes (até 8 letras cada) pelas mensagens do pedido
2. Escolha a cor
3. Você aprova a prévia antes da produção

CARACTERÍSTICAS
- Material: PETG (flexível, encaixa e solta da haste sem quebrar)
- Serve em taças de haste fina (vinho, espumante, água)
- Reutilizável

PRAZO
Produção em até 2 dias úteis após a aprovação + envio.
```

**Palavras-chave:** marcador de taça, marcador de taça personalizado, decoração réveillon, mesa posta, casamento, lembrancinha

---

## 6. Kit 10 plaquinhas de lugar com nome

**Preço:** R$ 69,90 · **Impressora:** V3 KE em lote (pausa para trocar a cor do nome) · **Pacote:** 25 × 20 × 6 cm, 250 g

| | Título |
|---|---|
| **Mercado Livre** | Kit 10 Plaquinhas Nome Convidado Casamento Lugar Mesa |
| **Shopee** | Kit 10 Plaquinhas com Nome de Convidado - Marcador de Lugar para Casamento, Réveillon, Batizado e Eventos |

**Variações:** Cor (branco com nome preto / vermelho com nome branco / preto com nome branco) · Kit 10 / 20 (anúncio separado para 50)

**Descrição:**

```text
Marcadores de lugar com o nome de cada convidado. Organizam a mesa e viram lembrancinha.

O QUE VOCÊ RECEBE
- 10 plaquinhas que ficam em pé sozinhas, cada uma com um nome

COMO PERSONALIZAR
1. Envie a lista com os 10 nomes pelas mensagens do pedido
2. Escolha a cor
3. Você aprova a prévia antes da produção

CARACTERÍSTICAS
- Material: PETG
- Tamanho aprox.: 8 x 4 cm
- Nome em relevo e em outra cor

PRAZO
Produção em até 2 dias úteis após a aprovação + envio. Para eventos com mais de 50 convidados, chame no chat.
```

**Palavras-chave:** plaquinha de lugar, marcador de lugar, nome convidado, decoração casamento, mesa posta, réveillon

---

## 7. Kit 3 plaquinhas de identificação pet

**Preço:** R$ 29,90 · **Impressora:** V3 KE · **Pacote:** 15 × 10 × 3 cm, 80 g

| | Título |
|---|---|
| **Mercado Livre** | Kit 3 Plaquinhas Identificação Pet Nome Telefone Coleira |
| **Shopee** | Kit 3 Plaquinhas de Identificação para Pet com Nome e Telefone - Tag para Coleira de Cachorro e Gato - Resistente |

**Categoria sugerida:** Animais › Cães › Coleiras e acessórios › Identificação

**Variações:** Formato (osso / redonda / coração) · Cor

**Descrição:**

```text
Se o seu pet se perder, quem encontrar sabe para quem ligar. Plaquinha com o nome dele e o seu telefone.

O QUE VOCÊ RECEBE
- 3 plaquinhas personalizadas (pode ser uma de cada cor) com argola de metal

COMO PERSONALIZAR
1. Envie pelas mensagens do pedido: nome do pet e telefone
2. Escolha o formato e as cores
3. Você aprova a prévia antes da produção

CARACTERÍSTICAS
- Material: PETG (resiste a água e a mordida leve, não enferruja)
- Tamanho aprox.: 5 x 2,8 cm
- Texto em relevo, não apaga com o tempo
- Leve: não pesa no pescoço do pet

PRAZO
Produção em até 2 dias úteis após a aprovação + envio.
```

**Palavras-chave:** plaquinha pet, identificação pet, plaquinha coleira, tag cachorro, plaquinha com nome, coleira gato

---

## 8. Placa QR Code de Pix ou Instagram para balcão

**Preço:** R$ 39,90 · **Impressora:** V3 KE (QR em duas cores, troca na camada) · **Pacote:** 20 × 15 × 6 cm, 200 g

| | Título |
|---|---|
| **Mercado Livre** | Placa Qr Code Pix Instagram Personalizada Balcão Loja |
| **Shopee** | Placa QR Code Personalizada para Pix, Instagram ou Cardápio - Display de Balcão para Loja, Salão e Restaurante |

**Categoria sugerida:** Indústria e Comércio › Equipamentos para comércio › Displays (ML)

**Variações:** Tipo (Pix / Instagram / WhatsApp / cardápio) · Cor (preto com QR branco / branco com QR preto)

**Descrição:**

```text
O cliente aponta a câmera e paga no Pix ou segue o seu Instagram na hora. Placa de balcão com o SEU QR Code.

O QUE VOCÊ RECEBE
- 1 placa de balcão com o seu QR Code e um texto (ex.: "Pague com Pix" ou o @ da loja)

COMO PERSONALIZAR
1. Envie pelas mensagens do pedido: a chave Pix, o link ou o @ do Instagram, e o texto
2. Escolha as cores
3. Você recebe uma prévia e testamos a leitura do QR antes de enviar

CARACTERÍSTICAS
- Material: PETG (não quebra se cair do balcão)
- Tamanho aprox.: 10 x 14 cm, QR com 6,5 cm
- Fica em pé sozinha

PRAZO
Produção em até 2 dias úteis após a aprovação + envio.

PARA EMPRESAS
Precisa de várias unidades para filiais? Chame no chat.
```

**Palavras-chave:** placa qr code, qr code pix, placa pix balcão, display qr code, plaquinha instagram, qr code personalizado

---

## Checklist de publicação

- [ ] Imprimir as amostras e tirar as fotos (Passo 0)
- [ ] Conferir preço e taxa de cada um na aba Calculadora da planilha
- [ ] Mercado Livre: publicar os 8 com prazo de fabricação de 2 dias
- [ ] Shopee: publicar os 8 e ligar a mensagem automática do chat
- [ ] Gravar um vídeo curto da impressora fazendo um nome e subir no anúncio da luminária e dos chaveiros
- [ ] Depois de 14 dias: anúncio com menos de 100 visitas → trocar título e foto principal ([`GIRO-SEM-ESTOQUE-PARADO.md`](GIRO-SEM-ESTOQUE-PARADO.md))

Mais 92 anúncios prontos estão em [`ANUNCIOS-TOP10.md`](ANUNCIOS-TOP10.md) e [`ANUNCIOS-DEMAIS-90.md`](ANUNCIOS-DEMAIS-90.md) para ir aumentando a vitrine.
