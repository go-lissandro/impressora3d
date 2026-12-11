# Amostras para as fotos dos anúncios

STLs prontos das amostras dos 8 anúncios do [`PUBLICAR-AGORA.md`](../../PUBLICAR-AGORA.md), com nomes de exemplo. É só abrir no fatiador com o perfil **PETG Masterprint** ([`CONFIG-PETG-FATIADOR.md`](../../CONFIG-PETG-FATIADOR.md)) e imprimir.

Todos foram conferidos: cada peça sai **inteira** (sem parte solta), **fechada** (sem erro de malha), **sem suporte** e cabe na mesa de 220 × 220 mm. O QR Code da placa foi lido por um leitor de QR e abre o seu WhatsApp.

## Fila de impressão

### V3 KE

| Arquivo | Cor | Troca de cor | Observação |
|---|---|---|---|
| `01-luminaria-maria-letras.stl` | Transparente ou natural | — | Deitada. 100 % de preenchimento deixa a luz mais uniforme |
| `01-luminaria-maria-base.stl` | Preto | — | De cabeça para baixo (a fenda encostada na mesa) |
| `01-luminaria-maria-tampa.stl` | Preto | — | Rebaixo para cima. Cole a fita de LED USB no canal |
| `05-marcadores-taca-6.stl` | Vermelho → branco | **2,4 mm** | 6 marcadores na mesma mesa |
| `06-plaquinhas-lugar-4.stl` | Branco → preto (ou vermelho → branco) | **3 mm** | 4 plaquinhas sem enfeite de Natal (servem o ano todo) |
| `07-plaquinhas-pet-3.stl` | Qualquer → contraste | **3 mm** | Kit de 3 em formato de osso (5 × 2,8 cm), com nome e telefone |
| `08-placa-qrcode-whatsapp.stl` | Branco → preto | **3 mm** | Placa de balcão 10 × 14,4 cm. QR do **seu WhatsApp**: serve de amostra e de display na feira e no balcão |

### S1 Pro

| Arquivo | Cor | Troca de cor | Observação |
|---|---|---|---|
| `02-chaveiros-lote-6.stl` | Vermelho → branco | **2,6 mm** | 6 chaveiros (Ana, Lucas, Maria, Pedro, Júlia, Davi). Fotografe espalhados |
| `03-topo-bolo-lucas-7.stl` | Uma cor | — | "7" + "Lucas", 9 × 13 cm com as hastes |
| `04-topo-casamento-ana-joao.stl` | Branco ou preto (data pode ser em outra cor) | **3 mm** (opcional) | "Ana & João" + "12.12.2026" em relevo, 17 × 10,5 cm |

**Troca de cor:** no fatiador, na barra de camadas, adicione uma **pausa / troca de filamento** na camada que começa na altura da tabela. Confira o tempo e os gramas no fatiador antes de anotar na planilha.

**Prévias** de cada peça estão em [`previas/`](previas/).

## Gerar de novo com outros nomes

Precisa do OpenSCAD e das fontes Pacifico e Poppins (Bold e Black), como explicado em [`../modelos-base/natal/README.md`](../modelos-base/natal/README.md). Edite os nomes no [`gerar-amostras.sh`](gerar-amostras.sh) e rode:

```bash
./gerar-amostras.sh
```

Para trocar o link do QR Code (Pix, Instagram, cardápio):

```bash
pip install qrcode
python3 ../modelos-base/ano-todo/gerar-qrcode.py "https://www.instagram.com/sua_loja"
```

## Modelos novos (usados nos pedidos)

Em [`../modelos-base/ano-todo/`](../modelos-base/ano-todo/):

| Arquivo | O que é |
|---|---|
| `topo-bolo.scad` | Topo de bolo de duas linhas com hastes. Linha de baixo em **contorno** (nome) ou **faixa** com texto em relevo (data) |
| `plaquinha-pet.scad` | Plaquinha em osso com nome e telefone. Modo lote para o kit de 3 |
| `placa-qrcode.scad` | Placa de balcão com QR Code, título e rodapé, com pé para ficar em pé |
| `gerar-qrcode.py` | Gera o `qr-dados.scad` com o QR do link ou do Pix do cliente |

Os da luminária, chaveiro, marcador de taça e plaquinha de lugar estão em [`../modelos-base/natal/`](../modelos-base/natal/).

**A cada pedido:** troque o texto, gere o STL, **mande a prévia para o cliente aprovar** e só depois imprima. No QR Code, teste a leitura com a câmera do celular antes de enviar.
