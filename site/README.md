# Site institucional: Oficina do Nome 3D

Site de uma página para a loja de personalizados. Está todo no arquivo [`index.html`](index.html), sem nenhuma dependência além das fontes do Google Fonts.

## O que tem

- **Personalizador ao vivo:** o visitante digita o nome, escolhe a letra (Cursiva = Pacifico, Clássica = Lobster, Forte = Poppins Black, Infantil = Fredoka, as mesmas dos [modelos-base](../artes/modelos-base/natal/)) e a cor, e vê a **luminária**, o **chaveiro** ou o **enfeite de Natal** com o nome dele.
- **Catálogo com 9 modelos.** Todos se redesenham com o nome digitado: luminária, kit de chaveiros, kit de enfeites, topo de bolo, plaquinhas de pet, placa QR Code, litofania, porta-medalhas e brindes com logo. Os preços vêm da planilha (a luminária com LED não está nela: usei R$ 99,90, dentro da faixa de anúncios de R$ 50 a R$ 150).
- **Faixa de Natal** com a data-limite de 15/12, **como funciona** em 4 passos, **material** (PETG sob encomenda), **empresas**, **onde comprar** e **dúvidas**.
- **Pedido pelo WhatsApp:** o formulário monta a mensagem com modelo, nome, quantidade, letra, cor e cidade, e o botão abre o WhatsApp com tudo pronto.
- Funciona no celular e no computador, com tema claro e escuro.

## Antes de publicar: troque os dados de exemplo

Abra o `index.html` num editor de texto (Bloco de Notas ou VS Code) e procure:

| O que trocar | Onde |
|---|---|
| **Nome da loja** "Oficina do Nome 3D" | No `<title>`, no logo do topo e no rodapé |
| **WhatsApp** | `const WA = "5511955550123";` (55 + DDD + número, só dígitos) e o texto "(11) 95555-0123" nas três vezes em que aparece |
| **Preços e descrições** | Lista `PRODUTOS` no script |
| **Links das lojas** | Seção "Onde comprar": troque pelos links da sua loja na Shopee, no Mercado Livre, no TikTok Shop e no Instagram |
| **Horário e entrega** | Rodapé |
| **Data do Natal** | "pedidos até 15/12" na faixa vermelha e nas dúvidas |

Depois, apague a frase do rodapé que diz que os dados são exemplos.

## Colocar no ar de graça

- **GitHub Pages:** no repositório, vá em Settings → Pages, escolha a branch e a pasta `/site` (ou mova o `index.html` para a raiz ou para `/docs`). O endereço fica `https://SEU-USUARIO.github.io/impressora3d/`.
- **Netlify Drop:** entre em [app.netlify.com/drop](https://app.netlify.com/drop) e arraste a pasta `site`. Sai um endereço na hora; dá para ligar um domínio próprio depois.

Coloque o link na bio do Instagram e do TikTok, no perfil do WhatsApp Business e no cartão que vai no pacote (veja [`ESTRATEGIAS-DIVULGACAO-VENDA.md`](../ESTRATEGIAS-DIVULGACAO-VENDA.md)).

## Cuidados

- As imagens do site são **ilustrações**, não fotos. Quando tiver fotos reais dos pedidos, use-as nos anúncios e, se quiser, troque os desenhos do catálogo por elas.
- Não coloque depoimentos ou números de vendas que não sejam reais.
