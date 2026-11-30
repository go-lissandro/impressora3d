#!/usr/bin/env bash
# Gera um STL de chaveiro para cada nome de um arquivo de texto (um nome por linha).
# Uso:   ./gerar-chaveiros.sh nomes.txt [fonte]
# Exemplo: ./gerar-chaveiros.sh festa-ana.txt "Pacifico"
# Os arquivos saem na pasta "stl-chaveiros", com o nome de cada pessoa.
# Precisa do OpenSCAD instalado (no Windows, rode pelo Git Bash ou use o modo "lote" do Customizer).
set -euo pipefail
lista="${1:?Informe o arquivo com os nomes, um por linha}"
fonte="${2:-Pacifico}"
pasta="stl-chaveiros"
modelo="$(dirname "$0")/chaveiro-nome.scad"
mkdir -p "$pasta"
while IFS= read -r nome || [ -n "$nome" ]; do
  nome="$(echo "$nome" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')"
  [ -z "$nome" ] && continue
  seguro="$(echo "$nome" | tr ' /' '__' | tr -d '"\\')"
  echo "Gerando: $nome"
  # Protege aspas e barras dentro do nome
  esc="${nome//\\/\\\\}"; esc="${esc//\"/\\\"}"
  openscad -q -o "$pasta/chaveiro_${seguro}.stl" -D "nome=\"$esc\"" -D "fonte=\"$fonte\"" "$modelo"
done < "$lista"
echo "Pronto: arquivos em $pasta/"
