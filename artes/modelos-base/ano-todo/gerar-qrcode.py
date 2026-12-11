#!/usr/bin/env python3
"""Gera o qr-dados.scad usado pela placa-qrcode.scad.

Uso:  python3 gerar-qrcode.py "texto ou link"
Exemplos:
  python3 gerar-qrcode.py "https://wa.me/5531975244344"
  python3 gerar-qrcode.py "https://www.instagram.com/sua_loja"
  python3 gerar-qrcode.py "<código Pix copia e cola do banco>"
Precisa da biblioteca qrcode:  pip install qrcode
Depois de imprimir, teste a leitura com a câmera do celular antes de enviar.
"""
import os
import sys

import qrcode

if len(sys.argv) != 2:
    sys.exit(__doc__)

qr = qrcode.QRCode(error_correction=qrcode.constants.ERROR_CORRECT_M, border=0)
qr.add_data(sys.argv[1])
qr.make(fit=True)
m = qr.get_matrix()
saida = os.path.join(os.path.dirname(os.path.abspath(__file__)), "qr-dados.scad")
with open(saida, "w") as f:
    f.write("// Gerado por gerar-qrcode.py para: %s\n" % sys.argv[1].replace("\n", " "))
    f.write("qr = [\n")
    f.write(",\n".join("  [" + ",".join("1" if v else "0" for v in linha) + "]" for linha in m))
    f.write("\n];\n")
print("QR %dx%d salvo em %s" % (len(m), len(m), saida))
