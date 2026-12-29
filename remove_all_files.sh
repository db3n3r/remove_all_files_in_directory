#!/bin/bash

ls -F | grep -v '/$'>lista.txt


while read line; do

        case $line in

                arquivo.txt)
                        echo "não remover";;

                "$(basename "$0")")
                        echo "não remover";;
                *)
                        rm "$line";
        esac


done <lista.txt
