// Árvore de Natal de encaixe: duas placas com fenda que se montam em cruz, sem cola
// Abra no OpenSCAD, ajuste no painel "Customizer", aperte F6 e exporte o STL (F7).
// As duas placas saem lado a lado na mesa. Imprima deitado, sem suporte.
// Cores: vermelho, branco, transparente ou preto. Uma placa de cada cor também fica bonita
// (vermelho + branco, preto + transparente).

/* [Árvore (mm)] */
altura = 150;
// As duas placas saem lado a lado: 2 x largura + 8 precisa caber na mesa (220 mm)
largura = 100;
// Número de andares de galhos
andares = 4;
espessura = 3;
// Folga da fenda (aumente se o encaixe ficar duro)
folga = 0.3;
// Altura do tronco
altura_tronco = 16;
largura_tronco = 22;

/* [Enfeites] */
// Furos redondos nos galhos (bolinhas vazadas)
com_bolinhas = true;
diametro_bolinha = 7;
// Estrela no topo
com_estrela = true;
// Nome ou mensagem em relevo no tronco, só na placa A (deixe vazio para não usar)
texto = "";
fonte_texto = "Poppins:style=Black";

/* [Avançado] */
$fn = 40;

h_copa = altura - altura_tronco - (com_estrela ? 14 : 0);

// Silhueta da árvore: andares de triângulos sobrepostos + tronco + estrela
module silhueta() {
    // Tronco
    translate([-largura_tronco / 2, 0]) square([largura_tronco, altura_tronco + 2]);
    // Andares (de baixo para cima, cada um mais estreito)
    for (i = [0 : andares - 1]) {
        y0 = altura_tronco + i * h_copa / (andares + 0.6);
        w = largura * (1 - i / (andares + 0.4));
        h = h_copa / (andares + 0.6) * 1.6;
        offset(r = 1.5) offset(delta = -1.5)
            polygon([[-w / 2, y0], [w / 2, y0], [0, min(y0 + h, altura_tronco + h_copa)]]);
    }
    // Estrela, com uma haste larga que a prende à copa mesmo com a fenda no meio
    if (com_estrela) translate([-(espessura + folga) / 2 - 3, altura_tronco + h_copa - 10])
        square([espessura + folga + 6, 16]);
    if (com_estrela) translate([0, altura_tronco + h_copa + 6])
        polygon([for (k = [0 : 9]) let(a = 90 + k * 36, r = k % 2 ? 4.5 : 11) [r * cos(a), r * sin(a)]]);
}

module bolinhas() {
    if (com_bolinhas) for (i = [0 : andares - 1]) {
        y = altura_tronco + (i + 0.45) * h_copa / (andares + 0.6);
        w = largura * (1 - i / (andares + 0.4)) * 0.5;
        for (s = [-1, 1]) translate([s * w * 0.55, y]) circle(d = diametro_bolinha * (1 - i * 0.12));
    }
}

module fenda(de_cima) {
    // Fenda até o meio da altura da copa, pelo centro
    meio = altura_tronco + h_copa / 2;
    larg = espessura + folga;
    if (de_cima) translate([-larg / 2, meio]) square([larg, altura]);
    else translate([-larg / 2, -1]) square([larg, meio + 1]);
}

module placa(de_cima) {
    linear_extrude(espessura) difference() {
        silhueta();
        bolinhas();
        fenda(de_cima);
    }
    // Texto em relevo no tronco (troque a cor na camada de cima da placa para destacar)
    if (texto != "" && de_cima) translate([0, altura_tronco / 2 + 1, espessura - 0.01])
        linear_extrude(1 + 0.01) intersection() {
            text(texto, size = min(8, largura_tronco * 1.6 / max(1, len(texto))), font = fonte_texto,
                 halign = "center", valign = "center");
            square([largura_tronco - 3, altura_tronco], center = true);
        }
}

// Placa A: fenda de cima para baixo. Placa B: fenda de baixo para cima
translate([-largura / 2 - 4, 0, 0]) placa(true);
translate([largura / 2 + 4, 0, 0]) placa(false);

echo(str("MONTAGEM: encaixe a placa com fenda embaixo por cima da placa com fenda em cima, em cruz. ",
         "Área na mesa: ", 2 * largura + 8, " x ", altura, " mm."));
