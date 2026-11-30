// Plaquinha de lugar da ceia com nome: fica em pé sozinha, com um pé na frente
// Abra no OpenSCAD, mude o nome no painel "Customizer", aperte F6 e exporte o STL (F7).
// Material: PETG VERMELHO na placa e BRANCO no nome. Deitada, sem suporte.
// Duas cores: troque o filamento na camada indicada no console. O alto do pé também sai branco,
// como neve na base.

/* [Nome] */
nome = "Ana";
fonte = "Pacifico"; // [Pacifico, Lobster, Poppins:style=Black, Poppins:style=Bold, Fredoka:style=Bold]
// Altura das letras (mm)
tamanho_letra = 16;
// Enfeite em cima do nome
enfeite = "estrela"; // [nenhum, estrela]

/* [Medidas (mm)] */
espessura = 3;
// Altura do nome em relevo
altura_letras = 1.2;
// Contorno da placa ao redor das letras
borda = 3;
// Altura da faixa embaixo do nome (vira o pé)
altura_faixa = 7;
// Profundidade do pé (quanto ele avança para a frente quando a plaquinha está em pé)
profundidade_pe = 16;

/* [Lote] */
lote = false;
nomes_lote = ["Ana", "Bruno", "Carla", "Davi", "Elisa", "Fábio"];
colunas = 2;
// Largura reservada para cada plaquinha (aumente se algum nome encostar no vizinho)
largura_celula = 100;
espaco_linhas = 4;

/* [Avançado] */
$fn = 48;

module texto_2d(t) {
    translate([0, altura_faixa + 1])
        text(t, size = tamanho_letra, font = fonte, halign = "center", valign = "baseline");
}

module estrela_2d(r) {
    polygon([for (i = [0 : 9]) let(a = 90 + i * 36, rr = i % 2 ? r * 0.45 : r) [rr * cos(a), rr * sin(a)]]);
}

// Faixa com a largura exata do nome (mais o enfeite), entre y0 e y1
module faixa(t, y0, y1) {
    intersection() {
        hull() { conteudo_2d(t); translate([0, -1000]) conteudo_2d(t); }
        translate([-2000, y0]) square([4000, y1 - y0]);
    }
}

module conteudo_2d(t) {
    texto_2d(t);
    // Estrela centralizada em cima do nome; o contorno da placa une as duas
    if (enfeite == "estrela")
        translate([0, altura_faixa + 1 + tamanho_letra * 1.5]) estrela_2d(tamanho_letra * 0.38);
}

module plaquinha(t) {
    // Placa: contorno do nome + faixa de baixo
    linear_extrude(espessura) offset(r = borda) {
        conteudo_2d(t);
        faixa(t, 0, altura_faixa);
        // Haste atrás do nome que liga a estrela ao resto da placa
        if (enfeite == "estrela")
            translate([-borda, altura_faixa]) square([2 * borda, tamanho_letra * 1.5]);
    }
    // Nome e enfeite em relevo
    translate([0, 0, espessura - 0.01]) linear_extrude(altura_letras + 0.01) conteudo_2d(t);
    // Pé: a faixa de baixo sobe até a profundidade do pé
    linear_extrude(profundidade_pe) translate([0, -borda]) offset(delta = borda) faixa(t, borda, altura_faixa);
}

altura_celula = tamanho_letra * 2.1 + altura_faixa + 2 * borda + espaco_linhas;

if (lote) {
    for (i = [0 : len(nomes_lote) - 1])
        translate([(i % colunas) * largura_celula, -floor(i / colunas) * altura_celula, 0]) plaquinha(nomes_lote[i]);
} else {
    plaquinha(nome);
}

echo(str("DUAS CORES: placa vermelha até ", espessura, " mm; troque para o branco nessa camada (nome e alto do pé)."));
echo("EM PÉ: a plaquinha se apoia na faixa de baixo, com o pé virado para a frente.");
