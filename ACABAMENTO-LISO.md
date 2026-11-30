# Acabamento liso: peça que não parece impressão 3D

Perfil e técnicas para o **PETG Masterprint** sair liso, sem cara de impressora, na **Ender 3 S1 Pro** e na **Ender 3 V3 KE**. Parte do perfil base de [`CONFIG-PETG-FATIADOR.md`](CONFIG-PETG-FATIADOR.md): aqui estão só as mudanças.

**Use este perfil nas peças-vitrine** (luminária, enfeite, topo de bolo, troféu, placa). Ele deixa a impressão de 50 a 80 % mais lenta. Em chaveiro de lote e peças funcionais, o perfil base basta.

---

## 1. O que entrega que é impressão 3D (e o que resolve)

| Marca | De onde vem | Solução (seção) |
|---|---|---|
| Linhas horizontais nas laterais | Camada grossa e parede externa rápida | Camada fina e parede externa lenta (2) |
| Risco vertical ou "costura" | Ponto onde cada volta começa e termina | Costura em chanfro, o "scarf" (3) |
| Degraus em curvas e topos inclinados | Camada fixa em superfície curva | Camada variável (2) |
| Topo com linhas de preenchimento | Última camada aparente | Ironing (4) |
| Fiapos, bolinhas e pontos | Filamento úmido, temperatura alta, retração | Secagem e ajuste (6) |
| Ondulação repetida ("ghosting") | Vibração em cantos | Aceleração menor e calibração (5) |
| Base alargada ("pé de elefante") | Primeira camada esmagada | Compensação e face na mesa (7) |

---

## 2. Perfil "PETG Acabamento liso"

Duplique o seu perfil de processo de PETG e mude:

| Campo (OrcaSlicer / Creality Print) | S1 Pro | V3 KE | Por quê |
|---|---|---|---|
| Altura de camada | **0,12 mm** (0,16 se precisar de rapidez) | igual | Linha de camada quase invisível |
| Camada variável (Variable layer height → Adaptive) | Ligada em peças curvas | igual | Afina só onde há curva e mantém rápido nas paredes retas |
| Gerador de paredes | **Arachne** | igual | Paredes contínuas em letras e cantos finos |
| Ordem das paredes | **Interna / Externa / Interna** | igual | A parede externa se apoia nas duas vizinhas e fica mais reta |
| Paredes | 3 a 4 | igual | Esconde o preenchimento por trás |
| Largura da parede externa | 0,40 mm | igual | Igual ao bico: traço mais fino e uniforme |
| Velocidade da parede externa | **25–30 mm/s** | **50–60 mm/s** | A causa nº 1 de superfície ruim é parede externa rápida |
| Aceleração da parede externa | **500 mm/s²** | **2000 mm/s²** | Menos ondulação nos cantos |
| Perímetros pequenos | 50 % da velocidade | igual | Letras e furos mais limpos |
| Evitar atravessar paredes | Ligado | igual | O bico não arrasta por cima da superfície pronta |
| Wipe nas paredes (limpar) | Ligado, 1 a 2 mm | igual | Fecha a volta sem bolinha |
| Ventoinha da peça | 40–50 % | igual | Contorno nítido sem perder a união das camadas |
| Bico | 230–235 °C (o mais baixo que a torre aprovou) | igual | Menos brilho irregular e menos fiapo |

### Truque para nomes em relevo

Nas peças com nome em relevo (enfeite, chaveiro, placa), a base reta não precisa de camada fina. No OrcaSlicer, use **"Adicionar intervalo de altura"** (Height range modifier): **0,20 mm até o topo da base** e **0,12 mm só na parte do nome**. O resultado fica igual e o tempo cai muito.

---

## 3. Costura invisível (scarf)

A costura é o risco vertical onde cada volta começa. No OrcaSlicer (e nas versões do Creality Print baseadas nele), em **Qualidade → Costura**:

| Campo | Valor |
|---|---|
| Posição da costura | **Traseira** ou **Alinhada** (peças com canto), **Aleatória** só em peças redondas se ainda sobrar marca |
| Scarf joint seam | **Condicional** (Contour) |
| Comprimento do scarf | 20 mm |
| Passos do scarf | 10 |
| Seam gap (folga da costura) | **10 %** (usuários relatam bom resultado em PETG) |

- **Confira o perfil do filamento:** alguns perfis de PETG vêm com o scarf desligado. Ligue lá também.
- **Em letras e peças com canto, a costura vai para o canto sozinha** e quase some. Na luminária, gire a peça no fatiador para a costura ficar na parte de trás.
- O scarf só funciona bem com **fluxo e Pressure Advance calibrados** (passos 2 e 3 da calibração do guia base).

## 4. Topo liso (ironing)

O ironing passa o bico quente de novo sobre a última camada, quase sem plástico, e alisa o topo. **No PETG, ele é mais difícil que no PLA:** faça um quadrado de teste antes.

| Campo (Qualidade → Ironing) | Valor inicial |
|---|---|
| Tipo | **Somente a superfície mais alta** (Topmost surface) |
| Padrão | Linhas, de preferência a 45° do preenchimento |
| Fluxo | **10 %** (teste de 8 a 12 %) |
| Espaçamento | 0,10 mm |
| Velocidade | **15 mm/s** (teste de 10 a 20) |

- Faixas ou falhas: aumente o fluxo em 2 %. Rebarba ou ondas: diminua o fluxo ou a velocidade.
- Use **5 camadas de topo** com padrão **Monotônico** para o ironing ter base firme.
- No enfeite e no chaveiro, ligue o ironing **só na face do nome** (modificador no fatiador) ou deixe desligado se o relevo for o destaque.

## 5. Máquina e calibração (onde nasce a ondulação)

- **Correias e rodinhas firmes:** ajuste as porcas excêntricas das rodinhas e a tensão das correias. Folga gera ondulação e camadas desalinhadas.
- **Eixo Z da S1 Pro:** limpe e lubrifique o fuso. Fuso torto ou sujo cria faixas horizontais repetidas (banding).
- **V3 KE:** rode a calibração automática do menu da impressora (nivelamento e, se disponível na sua versão, a de vibração) depois de qualquer ajuste mecânico.
- **Bico limpo:** PETG velho grudado no bico arrasta e mancha a peça. Limpe com escova de latão com o bico quente.
- **Pressure Advance (KE):** calibre de novo com o perfil liso. Valor errado aparece como cantos inchados ou falhados.

## 6. Filamento seco e sem fiapos

- **Seque antes das peças-vitrine:** 55–60 °C por 4 a 6 horas. PETG úmido deixa pontos, bolinhas e superfície áspera, e nenhuma configuração resolve isso.
- **Fiapos:** baixe 5 °C antes de aumentar a retração (detalhes no guia base).
- **Deslocamentos rápidos** (travel 150 mm/s na S1 Pro, 300 na KE) diminuem a gota que escorre entre uma parte e outra.

## 7. Orientação e primeira camada

- **A face mais lisa de qualquer peça é a que fica na mesa.** Sempre que der, coloque a face bonita para baixo:
  - **PEI lisa:** brilho de espelho.
  - **PEI texturizada:** fosco uniforme, com cara de peça injetada de loja. É o melhor acabamento "sem cara de 3D" para placas, plaquinhas de pet, base de luminária e peças planas.
- **Compensação de pé de elefante:** 0,10 a 0,15 mm (Qualidade → Precisão).
- **Curvas na horizontal:** gire a peça para que curvas fiquem nas laterais, e não no topo, onde viram degraus.
- **Chanfro em vez de arredondado** nas bordas de baixo: o chanfro de 45° imprime liso, e o arredondado embaixo fica em degraus.

## 8. Alternativa: textura fosca que esconde as camadas

Para bases, vasos e suportes, a **pele texturizada** (Fuzzy skin) faz o contrário de alisar: cria uma textura fosca e uniforme que **esconde completamente as camadas** e parece acabamento industrial.

| Campo (Outros → Fuzzy skin) | Valor |
|---|---|
| Aplicar em | Somente parede externa |
| Espessura | 0,2 mm |
| Distância entre pontos | 0,3 mm |

Ótima na **base da luminária** (preta texturizada com as letras lisas acesas) e em vasos. Não use em peças que precisam encaixar.

## 9. Acabamento depois de imprimir (quando precisa ficar perfeito)

- **Lixa d'água, molhada:** 220 → 400 → 600 → 1000, sem pular grão. O PETG empasta a seco; molhado, ele lixa bem.
- **Primer e pintura** (peças opacas): primer de enchimento em spray → lixa 600 → tinta spray → verniz. Fica com cara de peça de loja.
- **Resina epóxi cristal** (duas partes), em camada fina com pincel: brilho de vidro e cobre as linhas. **Não use em peça que encosta em alimento.**
- **Soprador térmico:** devolve o brilho depois de lixar, mas deforma a peça se ficar parado. Só teste em peça de descarte.
- **Acetona não funciona no PETG** (o vapor só alisa ABS e ASA).
- **Letras translúcidas da luminária e litofania: não lixe nem pinte.** Lixa deixa a peça leitosa e manchada na luz.

## 10. Teste antes de vender

1. Imprima a mesma peça-vitrine (uma letra da luminária ou um enfeite) com o perfil base e com o perfil liso.
2. Fotografe as duas com luz de lado (luz rasante mostra qualquer linha).
3. Use a melhor na foto do anúncio e anote o tempo e as gramas na planilha. **O tempo maior entra no custo:** a aba Produtos calcula o custo de máquina por hora.

Fontes: [OrcaSlicer, costura e scarf](https://www.orcaslicer.com/wiki/print_settings/quality/quality_settings_seam) · [Guia de scarf seams (Printables)](https://www.printables.com/model/783313-better-seams-an-orca-slicer-guide-to-using-scarf-s) · [Fórum Bambu Lab, scarf em PETG](https://forum.bambulab.com/t/divot-at-seam-with-petg/88288) · [OrcaSlicer, ironing](https://www.orcaslicer.com/wiki/print_settings/quality/quality_settings_ironing) · [Guia de ironing no OrcaSlicer](https://printago.io/guides/orca-slicer-ironing) · [All3DP, alisar PETG](https://all3dp.com/2/petg-smoothing/) · [3DInsider, pós-processamento de PETG](https://3dinsider.com/petg-post-processing)
