// Luminária com nome: modelo-base personalizável (letras + base para fita de LED + tampa)
// Abra no OpenSCAD, mude o nome no painel "Customizer", escolha a "peca", aperte F6 e exporte o STL (F7).
// Exporte as três peças: "letras", "base" e "tampa".
//
// Material: letras em PETG translúcido ou natural (espalha a luz), base e tampa em PETG opaco.
// Impressão:
//   letras: deitadas, sem suporte. Teste 100 % de preenchimento ou 2 paredes + giroide 15 %
//   base:   de cabeça para baixo (topo com a fenda encostado na mesa), sem suporte
//   tampa:  deitada, com o rebaixo para cima, sem suporte
// Montagem: cole a fita de LED USB (5 V, 8 a 10 mm de largura) no canal da tampa, com os LEDs
// para cima. Passe o cabo pela abertura de trás, encaixe a tampa por baixo da base e
// encaixe as letras na fenda de cima.
// Fontes: instale do Google Fonts (licença OFL, pode vender): Pacifico, Lobster, Poppins, Fredoka.

/* [Nome] */
nome = "Maria";
fonte = "Pacifico"; // [Pacifico, Lobster, Poppins:style=Black, Poppins:style=Bold, Fredoka:style=Bold]
// Altura das letras (mm). Com 40 mm cabem de 6 a 7 letras em Pacifico na mesa de 220 mm (ou ~270 mm girando 45°)
tamanho_letra = 40;
// Espaço entre as letras (1 = normal). Use menos de 1 nas fontes de forma para as letras se tocarem
espacamento = 1;

/* [Peça] */
peca = "tudo"; // [tudo, letras, base, tampa]

/* [Letras (mm)] */
// Espessura das letras (vira a altura na impressão)
espessura_letras = 8;
// Altura da barra visível embaixo do nome (ela une todas as letras numa peça só)
barra_visivel = 3;
// Quanto a aba entra na base
altura_aba = 10;
// Folga da fenda (aumente se a aba não entrar)
folga = 0.35;
// Fundo fino com o contorno do nome, atrás das letras. Une o pingo do "i", os acentos e as letras soltas
com_fundo = true;
// Quanto o fundo passa das letras. Se algum pingo ou acento ficar solto, aumente
raio_fundo = 3.5;
// Espessura do fundo
espessura_fundo = 2;

/* [Base (mm)] */
altura_base = 22;
profundidade_base = 40;
// Espaço da base além do nome, de cada lado
margem_lateral = 8;
espessura_parede = 2.4;
espessura_topo = 2.4;
// Largura da fita de LED
largura_fita = 10;
// Largura da abertura do cabo (atrás)
largura_cabo = 5;
altura_cabo = 7;

/* [Tampa (mm)] */
espessura_tampa = 1.6;
altura_encaixe = 3;
folga_tampa = 0.25;

/* [Avançado] */
$fn = 48;

module texto_2d() {
    // A linha de base do texto fica logo acima do fundo da barra visível
    translate([0, barra_visivel - 0.6])
        text(nome, size = tamanho_letra, font = fonte, halign = "center", valign = "baseline", spacing = espacamento);
}

// Faixa horizontal com exatamente a largura do texto, entre y0 e y1
module faixa_texto(y0, y1) {
    intersection() {
        hull() { texto_2d(); translate([0, -1000]) texto_2d(); }
        translate([-2000, y0]) square([4000, y1 - y0]);
    }
}

// Retângulo com a largura do texto e a profundidade pedida, centrado em y = 0
module retangulo_texto(prof) {
    translate([0, -prof / 2]) resize([0, prof]) faixa_texto(0, 1);
}

module contorno_base_2d() {
    offset(r = 3) offset(delta = margem_lateral - 3)
        retangulo_texto(profundidade_base - 2 * margem_lateral);
}

module letras() {
    linear_extrude(espessura_letras) {
        texto_2d();
        // Barra que une as letras e aba que entra na fenda
        faixa_texto(-altura_aba, barra_visivel);
    }
    // Fundo: fica encostado na mesa na impressão e virado para trás na luminária
    if (com_fundo) linear_extrude(espessura_fundo) intersection() {
        offset(r = raio_fundo) texto_2d();
        // Não desce para dentro da fenda
        translate([-2000, 0]) square([4000, 2000]);
    }
}

module base() {
    difference() {
        linear_extrude(altura_base) contorno_base_2d();
        // Vão interno, aberto embaixo
        translate([0, 0, -1]) linear_extrude(altura_base - espessura_topo + 1)
            offset(delta = -espessura_parede) contorno_base_2d();
        // Fenda das letras
        translate([0, 0, altura_base - espessura_topo - 1]) linear_extrude(espessura_topo + 2)
            offset(delta = folga / 2) translate([0, 0]) retangulo_texto(espessura_letras);
        // Abertura do cabo, no centro de trás, saindo por baixo
        translate([-largura_cabo / 2, 0, -1]) cube([largura_cabo, profundidade_base, altura_cabo + 1]);
    }
}

module tampa() {
    difference() {
        union() {
            linear_extrude(espessura_tampa) contorno_base_2d();
            // Encaixe que entra no vão da base
            translate([0, 0, espessura_tampa - 0.01]) linear_extrude(altura_encaixe) difference() {
                offset(delta = -(espessura_parede + folga_tampa)) contorno_base_2d();
                offset(delta = -(espessura_parede + folga_tampa + 1.6)) contorno_base_2d();
            }
        }
        // Canal para colar a fita de LED, embaixo da fenda
        translate([0, 0, espessura_tampa - 0.6]) linear_extrude(1)
            offset(delta = 0.5) intersection() {
                retangulo_texto(largura_fita);
                offset(delta = -(espessura_parede + 3)) contorno_base_2d();
            }
        // Passagem do cabo no encaixe
        translate([-largura_cabo / 2, 0, espessura_tampa - 0.1]) cube([largura_cabo, profundidade_base, altura_encaixe + 1]);
    }
}

if (peca == "letras") letras();
else if (peca == "base") base();
else if (peca == "tampa") tampa();
else {
    // Visualização montada
    color("SaddleBrown") translate([0, 0, -espessura_tampa]) tampa();
    color("DimGray") base();
    color("Khaki", 0.8) translate([0, espessura_letras / 2, altura_base]) rotate([90, 0, 0]) letras();
    echo("ATENÇÃO: esta é só a vista montada. Para exportar o STL, escolha a peça: letras, base ou tampa.");
}

echo(str("LUMINÁRIA: base com ", altura_base, " mm de altura e ", profundidade_base,
         " mm de profundidade. Confira no fatiador se o comprimento cabe na mesa (220 mm)."));
echo(str("FITA DE LED: corte no comprimento do canal da tampa (largura da fita: ", largura_fita, " mm)."));
