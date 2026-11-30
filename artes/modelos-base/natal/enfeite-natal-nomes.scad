// Enfeite de Natal com os nomes da família: modelo-base personalizável
// Abra no OpenSCAD, mude os textos no painel "Customizer", aperte F6 e exporte o STL (F7).
// Material: PETG Masterprint (transparente ou translúcido fica bonito contra a luz da árvore).
// Imprime deitado, sem suporte. Duas cores: troque o filamento na camada indicada no console.
// Fontes: instale do Google Fonts (licença OFL, pode vender): Pacifico, Lobster, Poppins, Fredoka.

/* [Textos] */
// Linha de cima (nome da família). Deixe vazio para não usar
linha1 = "Família Silva";
// Linha do meio (nomes)
linha2 = "Ana • João • Léo";
// Linha de baixo (ano ou mensagem)
linha3 = "Natal 2026";

/* [Fontes] */
fonte1 = "Pacifico"; // [Pacifico, Lobster, Poppins:style=Black, Poppins:style=Bold, Fredoka:style=Bold]
fonte2 = "Poppins:style=Bold"; // [Pacifico, Lobster, Poppins:style=Black, Poppins:style=Bold, Fredoka:style=Bold]
fonte3 = "Poppins:style=Bold"; // [Pacifico, Lobster, Poppins:style=Black, Poppins:style=Bold, Fredoka:style=Bold]
// Altura máxima das letras de cada linha (mm). Nomes longos diminuem sozinhos para caber
tamanho_max1 = 11;
tamanho_max2 = 7;
tamanho_max3 = 7;

/* [Formato e medidas (mm)] */
formato = "bola"; // [bola, estrela, placa]
// Diâmetro da bola, ponta a ponta da estrela ou largura da placa
tamanho = 90;
// Espessura da base
espessura_base = 3;
// Altura do texto e da borda em relevo
altura_relevo = 1.2;
// Borda em relevo acompanhando o formato
com_borda = true;
largura_borda = 2.2;
// Diâmetro do furo para pendurar
diametro_furo = 4;
// Distância mínima do texto até a borda
margem = 3;

/* [Avançado] */
$fn = 96;
// Largura média de cada letra em relação à altura, medida em cada fonte.
// Palavras curtas têm letras proporcionalmente mais largas; por isso há dois valores
function fatores(f) =
    f == "Pacifico" ? [0.78, 0.62] :
    f == "Lobster" ? [0.75, 0.58] :
    f == "Poppins:style=Black" ? [0.96, 0.72] :
    f == "Poppins:style=Bold" ? [0.92, 0.70] :
    f == "Fredoka:style=Bold" ? [0.82, 0.62] : [0.95, 0.75];
// 5 % de folga para o texto nunca encostar na borda
function fator_largura(f, n) = let(k = fatores(f)) 1.05 * (k[1] + (k[0] - k[1]) * min(1, 3 / max(n, 1)));

r = tamanho / 2;
// Tamanho da letra que cabe na largura disponível
function tamanho_auto(t, f, tmax, largura) =
    len(t) == 0 ? 0 : min(tmax, largura / (len(t) * fator_largura(f, len(t))));

// Largura útil em cada formato, na altura y
function largura_util(y) =
    formato == "bola"   ? 2 * sqrt(max(0, pow(r - largura_borda - margem, 2) - y * y)) :
    formato == "estrela" ? max(0, 2 * (r * 0.52 - margem) - abs(y) * 0.6) :
    /* placa */           tamanho - 2 * (largura_borda + margem);

// Posição vertical de cada linha
y1 = formato == "placa" ? tamanho * 0.15 : r * 0.27;
y2 = formato == "placa" ? 0 : -r * 0.01;
y3 = formato == "placa" ? -tamanho * 0.15 : -r * 0.26;

t1 = tamanho_auto(linha1, fonte1, tamanho_max1, largura_util(abs(y1) + tamanho_max1 / 2));
t2 = tamanho_auto(linha2, fonte2, tamanho_max2, largura_util(abs(y2) + tamanho_max2 / 2));
t3 = tamanho_auto(linha3, fonte3, tamanho_max3, largura_util(abs(y3) + tamanho_max3 / 2));

module estrela_2d(ro, ri) {
    polygon([for (i = [0 : 9]) let(a = 90 + i * 36, rr = i % 2 == 0 ? ro : ri) [rr * cos(a), rr * sin(a)]]);
}

// Contorno do enfeite (sem o furo)
module formato_2d() {
    if (formato == "bola") {
        circle(r = r);
        // "Tampinha" da bola, onde fica o furo
        translate([0, r - 1]) offset(r = 1.5) square([r * 0.36 - 3, 12 - 3], center = true);
    } else if (formato == "estrela") {
        offset(r = 2) offset(delta = -2) estrela_2d(r, r * 0.52);
    } else {
        // Placa com cantos arredondados e aba para pendurar
        offset(r = 6) square([tamanho - 12, tamanho * 0.62 - 12], center = true);
        translate([0, tamanho * 0.31]) circle(r = diametro_furo / 2 + 4);
    }
}

posicao_furo =
    formato == "bola" ? [0, r + 1.5] :
    formato == "estrela" ? [0, r - 14] :
    [0, tamanho * 0.31 + 1];

module textos_2d() {
    if (t1 > 0) translate([0, y1]) text(linha1, size = t1, font = fonte1, halign = "center", valign = "center");
    if (t2 > 0) translate([0, y2]) text(linha2, size = t2, font = fonte2, halign = "center", valign = "center");
    if (t3 > 0) translate([0, y3]) text(linha3, size = t3, font = fonte3, halign = "center", valign = "center");
}

difference() {
    union() {
        linear_extrude(espessura_base) formato_2d();
        translate([0, 0, espessura_base - 0.01]) linear_extrude(altura_relevo + 0.01) {
            textos_2d();
            if (com_borda) difference() {
                formato_2d();
                offset(delta = -largura_borda) formato_2d();
            }
            // Anel em volta do furo
            translate(posicao_furo) difference() {
                circle(d = diametro_furo + 3);
                circle(d = diametro_furo);
            }
        }
    }
    translate([posicao_furo[0], posicao_furo[1], -1]) cylinder(d = diametro_furo, h = 20);
}

echo(str("TAMANHO DAS LETRAS: linha 1 = ", t1, " mm, linha 2 = ", t2, " mm, linha 3 = ", t3,
         " mm (abaixo de 4 mm fica difícil de ler: encurte o texto ou aumente o enfeite)"));
echo(str("DUAS CORES: pause e troque o filamento na camada que começa em ", espessura_base, " mm"));
