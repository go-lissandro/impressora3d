// Placa de balcão com QR Code (Pix, Instagram, WhatsApp ou cardápio).
// O QR vem do arquivo qr-dados.scad, criado pelo gerar-qrcode.py:
//   python3 gerar-qrcode.py "https://wa.me/5531975244344"
// Impressão: deitada, sem suporte, PETG. Placa branca e QR preto: troque o filamento
// na camada indicada no console. A faixa de baixo vira o pé: a placa fica em pé sozinha.

include <qr-dados.scad>

/* [Texto] */
titulo = "PEÇA PELO";
subtitulo = "WhatsApp";
rodape = "(31) 97524-4344";
fonte_titulo = "Poppins:style=Black";
fonte_subtitulo = "Pacifico";
fonte_rodape = "Poppins:style=Bold";

/* [Peça (mm)] */
largura = 100;
// Tamanho do QR (mínimo 60 mm para ler de longe)
tamanho_qr = 70;
espessura = 3;
altura_relevo = 1;
raio_canto = 6;
// Pé: faixa de baixo que sobe para a placa ficar em pé
altura_pe = 12;
profundidade_pe = 22;

/* [Avançado] */
$fn = 48;

n = len(qr);
zona = 2;                       // margem branca em módulos (o QR precisa dela)
modulo = tamanho_qr / (n + 2 * zona);
y_qr = altura_pe + 20;          // canto de baixo do QR
altura = y_qr + tamanho_qr + 42;

module contorno() {
    translate([raio_canto, raio_canto]) offset(r = raio_canto)
        square([largura - 2 * raio_canto, altura - 2 * raio_canto]);
}

module qr_2d() {
    translate([(largura - tamanho_qr) / 2 + zona * modulo, y_qr + zona * modulo])
        for (r = [0 : n - 1]) for (c = [0 : n - 1])
            if (qr[r][c] == 1) translate([c * modulo, (n - 1 - r) * modulo]) square(modulo + 0.01);
}

module textos_2d() {
    translate([largura / 2, y_qr + tamanho_qr + 24]) resize([largura - 16, 0], auto = true)
        text(titulo, size = 10, font = fonte_titulo, halign = "center", valign = "baseline");
    translate([largura / 2, y_qr + tamanho_qr + 6]) text(subtitulo, size = 12, font = fonte_subtitulo, halign = "center", valign = "baseline");
    translate([largura / 2, altura_pe + 6]) resize([largura - 30, 0], auto = true)
        text(rodape, size = 7, font = fonte_rodape, halign = "center", valign = "baseline");
}

linear_extrude(espessura) contorno();
translate([0, 0, espessura - 0.01]) linear_extrude(altura_relevo + 0.01) { qr_2d(); textos_2d(); }
// Pé
intersection() {
    linear_extrude(profundidade_pe) contorno();
    cube([largura, altura_pe, profundidade_pe]);
}

echo(str("QR: ", n, " x ", n, " módulos de ", modulo, " mm (mínimo 1,6 mm)."));
echo(str("DUAS CORES: placa branca até ", espessura, " mm; troque para o preto nessa camada."));
echo(str("Medidas: ", largura, " x ", altura, " mm."));
