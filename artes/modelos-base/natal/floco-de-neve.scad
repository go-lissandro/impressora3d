// Floco de neve paramétrico: cada "semente" gera um desenho diferente
// Abra no OpenSCAD, mude a "semente" no painel "Customizer", aperte F6 e exporte o STL (F7).
// Material: PETG TRANSPARENTE (brilha com as luzes da árvore) ou BRANCO. Deitado, sem suporte.
// Kit: exporte 6 sementes diferentes, ou ligue "kit" para 6 flocos na mesma mesa.

/* [Desenho] */
// Troque o número para um desenho novo
semente = 7;
// Diâmetro, de ponta a ponta (mm)
tamanho = 70;
espessura = 2.4;
// Largura dos braços (mm). Não use menos de 2,4 em PETG
largura_braco = 3;

/* [Pendurar] */
com_furo = true;
diametro_furo = 3;

/* [Kit] */
// Ligue para imprimir 6 flocos diferentes de uma vez
kit = false;
sementes_kit = [3, 7, 12, 21, 34, 55];

/* [Avançado] */
$fn = 40;

module capsula(p1, p2, w) { hull() { translate(p1) circle(d = w); translate(p2) circle(d = w); } }

module floco(s) {
    r = tamanho / 2;
    lw = largura_braco;
    pos = rands(0.28, 0.78, 3, s);           // onde nascem os galhos, ao longo do braço
    comp = rands(0.16, 0.34, 3, s + 1);      // comprimento dos galhos
    ang = rands(35, 60, 1, s + 2)[0];        // ângulo dos galhos
    centro = rands(0.14, 0.24, 1, s + 3)[0]; // tamanho do hexágono do meio
    ponta = r - lw;
    linear_extrude(espessura) difference() {
        union() {
            for (k = [0 : 5]) rotate(k * 60) {
                capsula([0, 0], [ponta, 0], lw);
                for (i = [0 : 2]) {
                    x = pos[i] * ponta;
                    L = comp[i] * r * (1.15 - pos[i] * 0.6);
                    for (lado = [-1, 1])
                        capsula([x, 0], [x + L * cos(ang), lado * L * sin(ang)], lw * 0.85);
                }
            }
            circle(r = r * centro, $fn = 6);
            if (com_furo) translate([ponta, 0]) circle(d = diametro_furo + 2 * 1.8);
        }
        // Hexágono vazado no meio
        rotate(30) circle(r = r * centro * 0.5, $fn = 6);
        if (com_furo) translate([ponta, 0]) circle(d = diametro_furo);
    }
}

if (kit) {
    for (i = [0 : len(sementes_kit) - 1])
        translate([(i % 3) * (tamanho + 4), -floor(i / 3) * (tamanho + 4), 0]) floco(sementes_kit[i]);
    echo(str("KIT: 6 flocos, área de ", 3 * (tamanho + 4), " x ", 2 * (tamanho + 4), " mm (mesa: 220 x 220)"));
} else {
    floco(semente);
}
