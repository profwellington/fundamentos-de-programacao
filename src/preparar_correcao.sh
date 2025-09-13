#!/bin/bash

echo "CEDERJ - AD";

# Verifica se o script está sendo executado na pasta 'AD'
if [ "$(basename "$(pwd)")" = "AD" ];
    then echo "Verificação de segurança OK. Apagando arquivos e iniciando processo...";

    echo "--- Removendo arquivos de submissão online...";
    # Remove arquivos temporários de texto online do Moodle, se houver
    find . -name "*assignsubmission_onlinetext" -exec rm -rf {} +;

    echo "--- Extraindo arquivos e removendo os compactados originais...";
    # Encontra todos os arquivos com as extensões .zip, .rar ou .tar
    find . -type f \( -name "*.zip" -o -name "*.rar" -o -name "*.tar" \) -print0 | while IFS= read -r -d $'\0' file; do
        dir=$(dirname "$file")
        base_archive=$(basename "$file")
        extension="${base_archive##*.}"

        # echo "Processando: $file"
        # Entra no diretório do arquivo para extrair e remover
        (
            cd "$dir" || exit
            case "$extension" in
                zip)
                    # Une, extrai e, se tudo der certo, remove o .zip temporário E o original
                    zip -s 0 "$base_archive" --out "arquivo_completo.zip" && unzip -o "arquivo_completo.zip" && rm "arquivo_completo.zip" && rm "$base_archive"
                    ;;
                rar)
                    # Extrai e, se a extração for bem-sucedida, remove o .rar original
                    unrar x -o+ "$base_archive" && rm "$base_archive"
                    ;;
                tar)
                    # Extrai e, se a extração for bem-sucedida, remove o .tar original
                    tar -xf "$base_archive" && rm "$base_archive"
                    ;;
            esac
        )
    done

    echo "--- Ajustando permissões...";
    # Altera a permissão da pasta atual, suas subpastas e arquivos para 777
    chmod -R 777 .
    #echo "Permissão da pasta 'AD' alterada para 777."
    echo "Operação concluída.";
    
    else echo "ERRO: Operação cancelada. Você não está na pasta 'AD'.";
fi