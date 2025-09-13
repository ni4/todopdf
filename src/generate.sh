#!/bin/bash

BASE="tasks"
FILE="${BASE}.md"
CMD="pandoc ${FILE} -o ${BASE}.pdf --template=${BASE}.tex --pdf-engine xelatex"

last_hash=""

while true; do
    if [ -f "${FILE}" ]; then        
        current_hash=$(shasum -a 256 "${FILE}" | awk '{print $1}')

        if [ "$last_hash" != "$current_hash" ]; then
            echo "File content changed at $(date). Regenerating PDF..."
            eval "$CMD"
            last_hash=$current_hash
        fi
    fi
    sleep 30
done