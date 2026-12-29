#!/bin/bash

echo "Pasta: $PWD"
read -r -p "Apagar os arquivos desta pasta? [s/N] " resposta

case $resposta in
        [sS]|[sS][iI][mM])
                ;;
        *)
                echo "Cancelado. Nada foi apagado."
                exit 1;;
esac

# Só arquivos visíveis da pasta atual: pastas e arquivos ocultos ficam de fora.
while IFS= read -r -d '' caminho; do
        arquivo=${caminho#./}

        case $arquivo in
                arquivo.txt)
                        echo "não remover";;
                "$(basename "$0")")
                        echo "não remover";;
                *)
                        rm -- "$arquivo";;
        esac
done < <(find . -maxdepth 1 ! -type d ! -name '.*' -print0)
