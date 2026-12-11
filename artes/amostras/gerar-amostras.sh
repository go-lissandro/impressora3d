#!/usr/bin/env bash
# Gera os STLs das amostras de foto dos 8 anúncios do PUBLICAR-AGORA.md.
# Uso (na pasta artes/amostras):  ./gerar-amostras.sh
# Precisa do OpenSCAD e das fontes Pacifico, Poppins (Bold e Black).
set -euo pipefail
cd "$(dirname "$0")"
N=../modelos-base/natal
A=../modelos-base/ano-todo
mkdir -p stl previas

gera() { # saida modelo parametros...
  local out=$1 mod=$2; shift 2
  echo "== $out"
  openscad -q -o "stl/$out.stl" "$@" "$mod"
  # Prévia em PNG (opcional: precisa de tela; em servidor use xvfb-run)
  openscad -q -o "previas/$out.png" --imgsize=900,700 --viewall --autocenter --colorscheme=Tomorrow "$@" "$mod" 2>/dev/null \
    || echo "   (sem prévia PNG)"
}

# 1. Luminária com nome (V3 KE): três peças
gera 01-luminaria-maria-letras $N/luminaria-nome.scad -D 'nome="Maria"' -D 'peca="letras"'
gera 01-luminaria-maria-base   $N/luminaria-nome.scad -D 'nome="Maria"' -D 'peca="base"'
gera 01-luminaria-maria-tampa  $N/luminaria-nome.scad -D 'nome="Maria"' -D 'peca="tampa"'
# 2. Chaveiros com nome (S1 Pro, duas cores)
gera 02-chaveiros-lote-6 $N/chaveiro-nome.scad -D 'lote=true' \
  -D 'nomes_lote=["Ana","Lucas","Maria","Pedro","Júlia","Davi"]'
# 3. Topo de bolo nome e idade (S1 Pro)
gera 03-topo-bolo-lucas-7 $A/topo-bolo.scad -D 'linha_cima="7"' -D 'linha_baixo="Lucas"'
# 4. Topo de bolo de casamento (S1 Pro)
gera 04-topo-casamento-ana-joao $A/topo-bolo.scad -D 'linha_cima="Ana & João"' \
  -D 'fonte_cima="Pacifico"' -D 'tamanho_cima=24' -D 'linha_baixo="12.12.2026"' \
  -D 'fonte_baixo="Poppins:style=Bold"' -D "distancia_hastes=70" -D "estilo_baixo=\"faixa\"" -D "tamanho_baixo=14"
# 5. Marcadores de taça (V3 KE, lote de 6)
gera 05-marcadores-taca-6 $N/marcador-taca.scad -D 'lote=true' \
  -D 'nomes_lote=["Ana","Lucas","Maria","Pedro","Júlia","Davi"]'
# 6. Plaquinhas de lugar sem enfeite de Natal (V3 KE, lote de 4)
gera 06-plaquinhas-lugar-4 $N/plaquinha-lugar.scad -D 'lote=true' -D 'enfeite="nenhum"' \
  -D 'nomes_lote=["Ana","Lucas","Maria","Pedro"]'
# 7. Plaquinhas pet (V3 KE, kit de 3)
gera 07-plaquinhas-pet-3 $A/plaquinha-pet.scad -D 'lote=true'
# 8. Placa QR Code (V3 KE). O QR é o do qr-dados.scad (rode o gerar-qrcode.py para trocar)
gera 08-placa-qrcode-whatsapp $A/placa-qrcode.scad
# STL binário (menor): se tiver Python com trimesh, converte; senão fica em texto
python3 -c "import trimesh,glob;[trimesh.load(f).export(f) for f in glob.glob('stl/*.stl')]" 2>/dev/null || true
echo "Pronto: STLs em artes/amostras/stl e prévias em artes/amostras/previas"
