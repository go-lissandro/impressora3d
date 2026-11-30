// Árvore de Natal luminosa: árvore em PETG transparente (modo vaso) sobre uma base preta com vela de LED
// Abra no OpenSCAD, ajuste no painel "Customizer", escolha a "peca", aperte F6 e exporte o STL (F7).
// Exporte as duas peças: "arvore" e "base".
//
// arvore: PETG TRANSPARENTE, em MODO VASO (spiral vase), com 0 camadas de fundo (fica aberta embaixo).
//         Largura de linha 0,6 mm, bico 240-245 °C, ventoinha 30 %. Sem suporte.
// base:   PETG PRETO (ou vermelho), deitada, sem suporte.
// Montagem: coloque uma vela de LED a pilha (tipo "tealight", cerca de 38 mm) no rebaixo da base,
// ligue pelo furo de baixo e encaixe a árvore no sulco.

/* [Peça] */
peca = "tudo"; // [tudo, arvore, base]

/* [Árvore (mm)] */
altura = 140;
// Raio da árvore embaixo, na ponta das dobras
raio = 45;
// Número de dobras
pontas = 8;
// Profundidade das dobras (1 = sem dobra, 0.7 = dobra funda)
dobra = 0.82;
// Giro das dobras de baixo até o topo (graus)
torcao = 70;
// Largura do topo em relação à base (0.05 = quase em ponta)
topo = 0.06;

/* [Base (mm)] */
altura_base = 14;
// Quanto a base passa da árvore, em volta
margem_base = 8;
// Diâmetro do rebaixo da vela (vela tealight de LED: cerca de 38 mm)
diametro_vela = 39.5;
profundidade_vela = 9;
// Furo embaixo para empurrar o botão da vela
diametro_furo_botao = 22;
// Largura e profundidade do sulco onde a árvore encaixa
largura_sulco = 1.8;
profundidade_sulco = 3;

/* [Avançado] */
$fn = 96;

module estrela(r) {
    polygon([for (i = [0 : 2 * pontas - 1])
        let(a = i * 180 / pontas, rr = i % 2 ? r * dobra : r) [rr * cos(a), rr * sin(a)]]);
}

// Contorno de baixo da árvore, com as dobras arredondadas
module contorno() { offset(r = 3) offset(delta = -3) estrela(raio); }

module arvore() {
    linear_extrude(height = altura, twist = torcao, scale = topo, slices = ceil(altura / 2)) contorno();
}

module base() {
    rb = raio + margem_base;
    difference() {
        // Disco com chanfro na borda de cima
        union() {
            cylinder(r = rb, h = altura_base - 2);
            translate([0, 0, altura_base - 2]) cylinder(r1 = rb, r2 = rb - 2, h = 2);
        }
        // Rebaixo da vela
        translate([0, 0, altura_base - profundidade_vela]) cylinder(d = diametro_vela, h = profundidade_vela + 1);
        // Furo do botão
        translate([0, 0, -1]) cylinder(d = diametro_furo_botao, h = altura_base);
        // Sulco da árvore
        translate([0, 0, altura_base - profundidade_sulco]) linear_extrude(profundidade_sulco + 1) difference() {
            offset(delta = largura_sulco / 2) contorno();
            offset(delta = -largura_sulco / 2) contorno();
        }
    }
}

if (peca == "arvore") arvore();
else if (peca == "base") base();
else {
    color("DimGray") base();
    color("LightCyan", 0.55) translate([0, 0, altura_base - profundidade_sulco]) arvore();
    echo("ATENÇÃO: esta é só a vista montada. Para exportar o STL, escolha a peça: arvore ou base.");
}

echo(str("ÁRVORE: imprima em MODO VASO, com 0 camadas de fundo. Altura ", altura, " mm, diâmetro ", 2 * raio, " mm."));
