// Marcador de taça com nome: argola aberta que encaixa na haste da taça
// Abra no OpenSCAD, mude o nome no painel "Customizer", aperte F6 e exporte o STL (F7).
// Material: PETG VERMELHO com nome BRANCO, ou TRANSPARENTE com nome VERMELHO. Deitado, sem suporte.
// O PETG é flexível o bastante para a argola abrir e fechar na haste.

/* [Nome] */
nome = "Ana";
fonte = "Pacifico"; // [Pacifico, Lobster, Poppins:style=Black, Poppins:style=Bold, Fredoka:style=Bold]
tamanho_letra = 10;

/* [Medidas (mm)] */
espessura = 2.4;
altura_letras = 1;
borda = 2;
// Diâmetro da haste da taça (meça com régua; taças comuns têm de 6 a 9 mm)
diametro_haste = 8;
// Espessura do anel da argola
anel = 2.4;
// Abertura da argola, em relação ao diâmetro da haste (menor = prende mais)
abertura = 0.6;

/* [Lote] */
lote = false;
nomes_lote = ["Ana", "Bruno", "Carla", "Davi", "Elisa", "Fábio"];
colunas = 2;
largura_celula = 70;

/* [Avançado] */
$fn = 64;

ri = diametro_haste / 2;
ro = ri + anel;

module texto_2d(t) {
    text(t, size = tamanho_letra, font = fonte, halign = "left", valign = "center");
}

module marcador(t) {
    cx = -ro + borda * 0.6;
    difference() {
        union() {
            linear_extrude(espessura) {
                offset(r = borda) texto_2d(t);
                translate([cx, 0]) circle(r = ro);
            }
            translate([0, 0, espessura - 0.01]) linear_extrude(altura_letras + 0.01) texto_2d(t);
        }
        // Furo da haste e abertura virada para fora (lado oposto ao nome)
        translate([cx, 0, -1]) {
            cylinder(r = ri, h = 20);
            translate([-ro - 1, -diametro_haste * abertura / 2, 0]) cube([ro + 1, diametro_haste * abertura, 20]);
        }
    }
}

altura_celula = tamanho_letra * 1.5 + 2 * borda + 4;

if (lote) {
    for (i = [0 : len(nomes_lote) - 1])
        translate([(i % colunas) * largura_celula, -floor(i / colunas) * altura_celula, 0]) marcador(nomes_lote[i]);
} else {
    marcador(nome);
}

echo(str("DUAS CORES: troque o filamento na camada que começa em ", espessura, " mm."));
echo(str("TESTE: imprima um e prove na taça. Se ficar solto, diminua diametro_haste em 0,5 mm."));
