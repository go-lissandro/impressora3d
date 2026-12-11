// Plaquinha de identificação pet em formato de osso, com nome e telefone.
// Modo lote: as 3 plaquinhas do kit na mesma mesa.
// Impressão: deitada, sem suporte, PETG. Duas cores: troque o filamento na camada indicada no console.

/* [Texto] */
nome = "Thor";
telefone = "(31) 97524-4344";
fonte_nome = "Poppins:style=Black"; // [Pacifico, Lobster, Poppins:style=Black, Poppins:style=Bold, Fredoka:style=Bold]
fonte_telefone = "Poppins:style=Bold";
tamanho_nome = 9;
// Largura do telefone (o texto é ajustado para caber)
largura_telefone = 36;

/* [Peça (mm)] */
comprimento = 50;
altura = 28;
espessura = 3;
altura_letras = 0.8;
diametro_furo = 4;

/* [Lote] */
lote = false;
nomes_lote = ["Thor", "Mel", "Bob"];

/* [Avançado] */
$fn = 48;

r_ponta = altura * 0.3;

module osso_2d() {
    l = comprimento / 2 - r_ponta;
    for (s = [-1, 1]) for (t = [-1, 1]) translate([s * l, t * (altura / 2 - r_ponta)]) circle(r = r_ponta);
    square([2 * l, altura * 0.62], center = true);
    // Aba da argola, em cima no centro
    translate([0, altura * 0.31]) circle(r = diametro_furo / 2 + 2.6);
}

module texto_2d(n) {
    translate([0, 1.8]) text(n, size = tamanho_nome, font = fonte_nome, halign = "center", valign = "center");
    translate([0, -5]) resize([largura_telefone, 0], auto = true)
        text(telefone, size = 4, font = fonte_telefone, halign = "center", valign = "center");
}

module plaquinha(n) {
    difference() {
        linear_extrude(espessura) osso_2d();
        translate([0, altura * 0.31, -1]) cylinder(d = diametro_furo, h = espessura + 2);
    }
    translate([0, 0, espessura - 0.01]) linear_extrude(altura_letras + 0.01) texto_2d(n);
}

if (lote) {
    for (i = [0 : len(nomes_lote) - 1]) translate([0, -i * (altura + 14), 0]) plaquinha(nomes_lote[i]);
} else plaquinha(nome);

echo(str("DUAS CORES: troque o filamento na camada que começa em ", espessura, " mm."));
echo("Use argola de metal de 15 a 20 mm.");
