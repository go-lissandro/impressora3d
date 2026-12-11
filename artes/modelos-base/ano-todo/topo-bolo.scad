// Topo de bolo personalizado: duas linhas de texto + hastes para espetar no bolo.
// Serve para "nome e idade" (aniversário) e para "nomes e data" (casamento).
// Abra no OpenSCAD, troque os textos no Customizer, F6 e exporte o STL (F7).
// Impressão: deitado, sem suporte, PETG. Uma cor só (ou troque a cor na camada indicada no console).
// Fontes: Google Fonts (licença OFL, pode vender): Pacifico, Lobster, Poppins, Fredoka.

/* [Textos] */
// Linha de cima (ex.: a idade "7", ou os nomes "Ana & João")
linha_cima = "7";
fonte_cima = "Poppins:style=Black"; // [Pacifico, Lobster, Poppins:style=Black, Poppins:style=Bold, Fredoka:style=Bold]
tamanho_cima = 50;
// Linha de baixo (ex.: o nome "Lucas", ou a data "12.12.2026"). Deixe vazia para uma linha só
linha_baixo = "Lucas";
fonte_baixo = "Pacifico"; // [Pacifico, Lobster, Poppins:style=Black, Poppins:style=Bold, Fredoka:style=Bold]
tamanho_baixo = 26;
// Estilo da linha de baixo: "contorno" (letras unidas, bom para nomes) ou "faixa" (plaquinha com o texto em relevo, bom para datas e textos pequenos)
estilo_baixo = "contorno"; // [contorno, faixa]
// Distância entre as linhas (negativo aproxima e funde as linhas)
distancia_linhas = -2;
espacamento = 1;

/* [Peça (mm)] */
espessura = 3;
// Relevo do texto na faixa
altura_relevo = 1.2;
// Contorno que une as letras numa peça só
borda = 2.5;
// Hastes que entram no bolo
numero_hastes = 2; // [1, 2]
comprimento_haste = 55;
largura_haste = 5;
// Distância entre as duas hastes
distancia_hastes = 50;

/* [Avançado] */
$fn = 40;

// Altura aproximada da linha de baixo acima da linha de base (letras maiúsculas e números)
alt_baixo = linha_baixo == "" ? 0 : tamanho_baixo * 0.75;
y_cima = alt_baixo + (linha_baixo == "" ? 0 : distancia_linhas + borda * 2 + (estilo_baixo == "faixa" ? 5 : 0));

module texto_baixo() {
    text(linha_baixo, size = tamanho_baixo, font = fonte_baixo, halign = "center", valign = "baseline", spacing = espacamento);
}

module texto_cima() {
    translate([0, y_cima])
        text(linha_cima, size = tamanho_cima, font = fonte_cima, halign = "center", valign = "baseline", spacing = espacamento);
}

module textos() {
    if (linha_baixo != "" && estilo_baixo == "contorno") texto_baixo();
    texto_cima();
}

// Faixa com cantos redondos do tamanho do texto de baixo
module faixa() {
    offset(r = 3) hull() texto_baixo();
}

module haste(x) {
    translate([x, 0]) polygon([
        [-largura_haste / 2, borda + 2], [largura_haste / 2, borda + 2],
        [largura_haste / 2, -comprimento_haste + largura_haste], [0, -comprimento_haste],
        [-largura_haste / 2, -comprimento_haste + largura_haste]]);
}

module hastes() {
    if (numero_hastes == 1) haste(0);
    else { haste(-distancia_hastes / 2); haste(distancia_hastes / 2); }
}

linear_extrude(espessura) {
    offset(r = borda) offset(delta = 0.01) textos();
    if (linha_baixo != "" && estilo_baixo == "faixa") faixa();
    // Barra na linha de base: garante que as hastes peguem no texto
    hull() for (s = numero_hastes == 1 ? [0] : [-1, 1])
        translate([s * distancia_hastes / 2, borda]) square([largura_haste + 2 * borda, 2 * borda + 2], center = true);
    hastes();
}
// Texto em relevo sobre a faixa (pode trocar a cor nessa camada)
if (linha_baixo != "" && estilo_baixo == "faixa")
    translate([0, 0, espessura - 0.01]) linear_extrude(altura_relevo + 0.01) texto_baixo();

if (estilo_baixo == "faixa") echo(str("DUAS CORES (opcional): troque o filamento na camada que começa em ", espessura, " mm."));
echo(str("TOPO: confira na prévia se as duas linhas ficaram unidas. Se separarem, diminua distancia_linhas."));
echo(str("USO: envolva as hastes em papel-filme antes de espetar no bolo."));
