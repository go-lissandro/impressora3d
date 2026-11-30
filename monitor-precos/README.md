# Monitor de preços de filamento

Contexto do projeto que acompanha o preço de filamento (PETG, PLA etc.) nas lojas online e avisa quando aparece uma oportunidade de compra. O objetivo é baixar o custo por kg, que é o maior custo variável de cada peça (veja a seção 2 do [README principal](../README.md) e a [planilha de preços](../planilha-precos-impressao3d.xlsx)).

> **Situação:** só o modelo de dados existe, em [`prisma/schema.prisma`](prisma/schema.prisma). O robô de coleta, os alertas e o painel ainda não foram escritos.

---

## 1. Como funciona (visão geral)

1. Cada **produto** que você quer comprar (ex.: "PETG Masterprint preto 1 kg") é cadastrado com um preço-alvo.
2. Cada produto tem um ou mais **anúncios** (o mesmo filamento no Mercado Livre, na Amazon, na loja do fabricante...).
3. Uma **execução** periódica visita os anúncios ativos, extrai preço, preço no Pix, frete e estoque, e grava um **snapshot**.
4. Se o preço bater uma regra, sai um **alerta** (Telegram, WhatsApp ou e-mail, ainda a definir).
5. A coleta usa um serviço pago por **créditos**. Cada gasto fica num registro para não estourar o orçamento do mês.

```
Product 1 ── N Listing 1 ── N PriceSnapshot
                    └─── N Alert
CreditLedger (gasto de créditos, opcionalmente ligado a um Listing)
Run          (resumo de cada execução)
```

## 2. Os modelos

| Modelo | Para que serve | Campos que merecem atenção |
|---|---|---|
| `Product` | O filamento que você quer comprar | `targetPrice` (preço do rolo) e `targetPricePerKg` (preço por kg, depende de `weightGrams`). `mustContain` e `mustNotContain` conferem o título do anúncio, para não confundir PETG com PLA, 1 kg com 250 g ou cor errada. |
| `Listing` | Um anúncio daquele produto numa loja | `active` liga e desliga a coleta. `preferLlm` pula direto para a extração por IA em sites difíceis. `consecutiveFailures` e `consecutiveBlocked` servem para desativar ou adiar anúncios que vivem falhando. |
| `PriceSnapshot` | Uma leitura do anúncio | `status`: o resultado da leitura (tabela abaixo). `method`: como o preço foi achado (`jsonld` → `meta` → `regex` → `llm`, do mais barato e confiável para o mais caro). `confidence`: `low` quando o valor deve ser conferido antes de gerar alerta. |
| `Alert` | Um aviso enviado | O índice `[listingId, type, sentAt]` serve para não repetir o mesmo aviso em pouco tempo. |
| `CreditLedger` | Cada gasto de créditos do serviço de coleta | `kind`: `scrape`, `scrape_json` ou `search`. Somando por mês, você sabe quanto do orçamento já foi usado. |
| `Run` | Resumo de cada execução | `budgetWarned` registra se essa execução já avisou que o orçamento está acabando. |

### Status de um snapshot

| Status | Significado |
|---|---|
| `ok` | Preço lido e título confere com o produto |
| `title_mismatch` | A página não é o produto certo (falhou em `mustContain` ou `mustNotContain`) |
| `suspicious` | Preço lido, mas fora do esperado (ex.: R$ 9,90 num rolo de 1 kg). Não gera alerta. |
| `blocked` | A loja bloqueou a coleta (captcha, 403) |
| `error` | Falha técnica (timeout, página mudou) |
| `skipped_budget` | Não coletado porque o orçamento de créditos acabou |

### Tipos de alerta

| Tipo | Quando dispara |
|---|---|
| `BELOW_TARGET` | Preço ficou abaixo de `targetPrice` ou de `targetPricePerKg` |
| `DROP` | Preço caiu em relação à leitura anterior |
| `ALL_TIME_LOW` | Menor preço já registrado para aquele anúncio |
| `BACK_IN_STOCK` | Estava sem estoque e voltou |

## 3. Pontos em aberto

Melhorias levantadas na revisão do schema e ainda **não aplicadas** em `schema.prisma`:

1. **Índices em `Listing`:** `@@index([productId])` (o Postgres não indexa chave estrangeira sozinho) e `@@index([active, lastCheckedAt])` para escolher rápido o que coletar.
2. **Apagar anúncio:** hoje a relação é `Restrict`, então um anúncio com snapshots não pode ser apagado. Escolher entre `onDelete: Cascade` e a regra "nunca apagar, só desativar".
3. **`CreditLedger.listingId` sem relação:** declarar a relação (`onDelete: SetNull`) para o banco recusar ids que não existem.
4. **Ligar o `Run` ao que aconteceu nele:** colocar `runId` em `PriceSnapshot` e em `CreditLedger`, para os totais da execução saírem de uma consulta e não de contadores.
5. **Origem do alerta:** colocar `snapshotId` em `Alert`, e `previousPrice` para o `DROP`.
6. **Qual preço vale:** definir se `pricePerKg` e a comparação com o alvo usam `price`, `pixPrice` ou um deles com `shipping`, e usar a mesma regra em todo lugar.
7. **Enums:** trocar `status`, `method`, `confidence`, `Alert.type` e `CreditLedger.kind` de `String` para `enum` do Prisma.
8. **Datas:** colocar `createdAt` em `Product` e `Listing`.

## 4. Decisões ainda não tomadas

- Linguagem e onde roda (ex.: Node + TypeScript num cron, numa Cloudflare Worker ou num servidor pequeno)
- Qual serviço de coleta e qual o orçamento mensal de créditos
- Por onde saem os alertas (Telegram, WhatsApp, e-mail)
- Cada quanto tempo coletar e quanto tempo esperar antes de repetir o mesmo alerta
- Frete: com qual CEP calcular
