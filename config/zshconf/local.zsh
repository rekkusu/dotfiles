
add_path_if_exists /usr/local/texlive/2024/bin/x86_64-linux
add_path_if_exists $HOME/.cargo/bin
add_path_if_exists /home/rex/.dotnet/tools

source `dirname $0`/gadgets/vscode.zsh
