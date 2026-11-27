#!/bin/bash

set -e

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
DATA_DIR="$ROOT_DIR/data"
DATA_GOUV="https://www.data.gouv.fr/api/1/datasets/r"

# Generic download function
download() {
    local file="$DATA_DIR/$1"
    local url="$2"

    mkdir -p "$(dirname "$file")"

    if [ -s "$file" ]; then
        echo "Already downloaded: $1"
        return
    fi

    echo "Downloading: $1"
    wget -q --show-progress -O "$file.tmp" "$url"
    mv "$file.tmp" "$file"
}

#################### SIS ####################

download "sis/interventions2024.csv" "$DATA_GOUV/162d7179-fed4-4050-b44b-a3b5e56aefef"
download "sis/interventions2023.csv" "$DATA_GOUV/f4a75602-1d30-48c2-a2c6-904301f61edb"
download "sis/interventions2022.csv" "$DATA_GOUV/d9c2f77b-c779-43ad-a38c-9284e2d3c067"
download "sis/interventions2021.csv" "$DATA_GOUV/7700a7b4-c1bf-4fe8-b698-4d40d1b53073"
download "sis/interventions2020.csv" "$DATA_GOUV/e94b19b3-85ac-423e-b840-41492706ac23"
download "sis/interventions2019.csv" "$DATA_GOUV/40f0faa1-a856-4aec-b399-57e23ad64ea3"
download "sis/interventions2018.csv" "$DATA_GOUV/ae80a99b-cd97-4383-9871-9956b030252e"
download "sis/interventions2017.csv" "$DATA_GOUV/420b95ae-129d-43a1-a8cb-2d950c60987a"
