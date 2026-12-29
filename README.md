# remove_all_files_in_directory

Script Bash que apaga os arquivos da pasta atual, com uma lista de exceções.

> **Atenção:** os arquivos são apagados de vez, sem passar pela lixeira.

## Uso

Entre na pasta que quer limpar e rode o script a partir dela:

```bash
cd /caminho/da/pasta
bash /caminho/do/remove_all_files.sh
```

O script mostra a pasta e pede confirmação. Só `s` ou `sim` apaga; qualquer outra resposta cancela.

## O que não é apagado

- Pastas e o que há dentro delas
- Arquivos ocultos (com nome começado por `.`)
- O próprio script
- Os arquivos da lista de exceções, que vem com `arquivo.txt`

## Como ajustar as exceções

As exceções ficam no `case $arquivo in` de `remove_all_files.sh`. Para proteger outros arquivos, separe os nomes com `|`:

```bash
arquivo.txt|notas.md|"meu arquivo.txt"|*.pdf)
        echo "não remover";;
```

- Nomes com espaço vão entre aspas.
- `*.pdf`, sem aspas, protege todos os arquivos com essa extensão.
- Mantenha as exceções antes da linha `*)`, que apaga todo o resto.
