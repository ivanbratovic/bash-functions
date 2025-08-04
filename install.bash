#!/bin/bash

unalias -a

SCRIPTS_DIR="$(dirname "${BASH_SOURCE[0]}")/functions"
OUTFILE=".bash_functions"

echo -e "#!/bin/bash\n\nunalias -a" > $OUTFILE

for func_file in "$SCRIPTS_DIR"/*.bash; do
    if [[ "$(basename "$func_file")" != "load-all.bash" ]]; then
        cat $func_file | grep -Ev "^#!" | grep -Ev "^source " >> $OUTFILE
    fi
done

mv $OUTFILE ~

BASHRC_LINE="source ~/$OUTFILE"

if [ -z "$(grep "$BASHRC_LINE" ~/.bashrc)" ]; then
    echo -e "\n$BASHRC_LINE" >> ~/.bashrc
fi