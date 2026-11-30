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
download "sis/interventions2016.csv" "$DATA_GOUV/28d53066-a36b-4171-9e0a-13ea32e3ea62"
download "sis/interventions2015.csv" "$DATA_GOUV/ec378d46-7bc4-4149-9b1b-b24ebc0bbbd4"
download "sis/interventions2014.csv" "$DATA_GOUV/9e4edca9-5f06-4e1a-b68e-acf6f1586c10"
download "sis/interventions2013.csv" "$DATA_GOUV/1f79704a-1301-448a-a66a-83d03ca64e4d"
download "sis/interventions2012.csv" "$DATA_GOUV/2f16ac32-c806-4d64-89f3-825d3b2b07b8"
download "sis/interventions2011.csv" "$DATA_GOUV/94a3256b-9cba-4f2b-9325-3755570b26d0"
download "sis/interventions2010.csv" "$DATA_GOUV/3cfbc263-27fc-413b-bf66-e5013b771b13"
