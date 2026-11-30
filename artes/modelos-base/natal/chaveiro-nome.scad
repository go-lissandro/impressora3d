// Chaveiro com nome: modelo-base personalizável
// Abra no OpenSCAD, mude o nome no painel "Customizer", aperte F6 e exporte o STL (F7).
// Material: PETG Masterprint. Imprime deitado, sem suporte.
// Fontes: instale do Google Fonts (licença OFL, pode vender): Pacifico, Lobster, Poppins, Fredoka.

/* [Nome] */
// Nome que vai no chaveiro
nome = "Ana";
// Fonte (instale antes no computador)
fonte = "Pacifico"; // [Pacifico, Lobster, Poppins:style=Black, Poppins:style=Bold, Fredoka:style=Bold]
// Altura das letras (mm). 12 a 16 fica bom
tamanho_letra = 14;
// Espaço entre as letras (1 = normal). Nas fontes de forma, 0.95 deixa as letras encostadas
espacamento = 1;

/* [Medidas (mm)] */
// Espessura da base
espessura_base = 2.6;
// Altura do nome acima da base (0 = sem relevo, peça lisa de uma cor)
altura_letras = 1.4;
// Contorno da base ao redor das letras
borda = 2.5;
// Diâmetro do furo da argola
diametro_furo = 4.5;
// Largura do anel em volta do furo
largura_anel = 2.5;

/* [Lote: vários nomes na mesma mesa] */
// Ligue para imprimir a lista de nomes abaixo de uma vez
lote = false;
// Lista de nomes do lote (edite no arquivo)
nomes_lote = ["Ana", "Bruno", "Carla", "Davi", "Eduarda", "Felipe", "Gabriel", "Helena"];
// Quantas colunas na mesa
colunas = 2;
// Largura reservada para cada chaveiro (mm). Aumente se algum nome encostar no outro
largura_celula = 95;
// Espaço entre linhas (mm)
espaco_linhas = 4;

/* [Avançado] */
$fn = 48;

raio_anel = diametro_furo / 2 + largura_anel;

module texto_2d(t) {
    text(t, size = tamanho_letra, font = fonte, halign = "left", valign = "center", spacing = espacamento);
}

module chaveiro(t) {
    difference() {
        union() {
            // Base: contorno do nome + anel da argola
            linear_extrude(espessura_base) {
                offset(r = borda) texto_2d(t);
                translate([-raio_anel + borda * 0.6, 0]) circle(r = raio_anel);
            }
            // Nome em relevo
            if (altura_letras > 0)
                translate([0, 0, espessura_base - 0.01])
                    linear_extrude(altura_letras + 0.01) texto_2d(t);
        }
        // Furo da argola
        translate([-raio_anel + borda * 0.6, 0, -1])
            cylinder(d = diametro_furo, h = espessura_base + altura_letras + 2);
    }
}

altura_celula = tamanho_letra * 1.5 + 2 * borda + espaco_linhas;

if (lote) {
    for (i = [0 : len(nomes_lote) - 1])
        translate([(i % colunas) * largura_celula, -floor(i / colunas) * altura_celula, 0])
            chaveiro(nomes_lote[i]);
    linhas = ceil(len(nomes_lote) / colunas);
    echo(str("LOTE: ", len(nomes_lote), " chaveiros, área aproximada ",
             colunas * largura_celula, " x ", linhas * altura_celula, " mm (mesa: 220 x 220)"));
} else {
    chaveiro(nome);
}

if (altura_letras > 0)
    echo(str("DUAS CORES: pause e troque o filamento na camada que começa em ",
             espessura_base, " mm"));
