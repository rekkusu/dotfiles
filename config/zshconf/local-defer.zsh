
gadgets=( \
    bun \
    claude \
    gcloud \
    golang \
    rye \
    wsl \
)

for gadget in $gadgets; do
    source `dirname $0`/gadgets/$gadget.zsh
done


unset gadgets
