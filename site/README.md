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

## Colocar no ar de graça: Cloudflare Pages

Use o **[Cloudflare Pages](https://pages.cloudflare.com)**. O plano grátis tem visitas ilimitadas ao site estático (segundo a [documentação de limites](https://developers.cloudflare.com/pages/platform/limits)), HTTPS e domínio próprio sem custo, e publica sozinho a cada mudança no repositório. Confira os termos de uso ao criar a conta.

### Opção 1: ligado ao GitHub (recomendado)

Cada vez que o `site/index.html` mudar no GitHub, o site se atualiza sozinho.

1. Crie uma conta em [dash.cloudflare.com](https://dash.cloudflare.com).
2. Vá em **Workers & Pages** → **Create** → aba **Pages** → **Connect to Git**.
3. Autorize o GitHub e escolha o repositório `impressora3d`.
4. Na configuração:
   - **Production branch:** a branch principal do repositório
   - **Framework preset:** None
   - **Build command:** deixe vazio
   - **Build output directory:** `site`
5. Clique em **Save and Deploy**. Em cerca de um minuto, o site fica no ar num endereço `https://NOME-DO-PROJETO.pages.dev`.

### Opção 2: só arrastar a pasta

1. **Workers & Pages** → **Create** → aba **Pages** → **Upload assets**.
2. Dê um nome ao projeto e arraste a pasta `site`.
3. Para atualizar, repita o envio com a pasta nova.

### Domínio próprio (.com.br)

1. Registre o domínio no [Registro.br](https://registro.br). Segundo guias de 2026, o .com.br custa cerca de R$ 40 por ano; confira o valor no site. Com MEI, registre no CNPJ.
2. No Cloudflare, abra o projeto → **Custom domains** → **Set up a custom domain** e digite o seu domínio (por exemplo, `suamarca.com.br`).
3. O Cloudflare mostra o que configurar. O caminho mais simples é adicionar o domínio como site no Cloudflare e trocar os **servidores DNS** no Registro.br pelos que o Cloudflare indicar.
4. A troca de DNS pode levar algumas horas. Depois disso, o site abre no seu domínio, com HTTPS.

### Por que não outros provedores

- **GitHub Pages:** a documentação diz que ele não é para negócio online nem site de vendas. Mesmo sem pagamento no site, uma loja fica numa zona cinzenta.
- **Vercel:** o plano grátis é para uso pessoal, sem fins comerciais.
- **Netlify:** também funciona e pode ser a segunda opção, mas confira as regras do plano grátis.

Coloque o link na bio do Instagram e do TikTok, no perfil do WhatsApp Business e no cartão que vai no pacote (veja [`ESTRATEGIAS-DIVULGACAO-VENDA.md`](../ESTRATEGIAS-DIVULGACAO-VENDA.md)).

## Cuidados

- As imagens do site são **ilustrações**, não fotos. Quando tiver fotos reais dos pedidos, use-as nos anúncios e, se quiser, troque os desenhos do catálogo por elas.
- Não coloque depoimentos ou números de vendas que não sejam reais.
