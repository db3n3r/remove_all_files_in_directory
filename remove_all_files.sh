#!/bin/bash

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
