# https://superuser.com/questions/1840395/complete-overview-of-bash-and-zsh-startup-files-sourcing-order
# .zshenv -> .zprofile -> .zshrc -> .zlogin -> .zlogout

# zoxide
path+=("/home/$USER/.local/bin")
# Rust software
path+=("/home/$USER/.cargo/bin/")
#export PATH="/opt/nvim-linux64/bin:$PATH"
# Provides path for ruby gems
path+=("/home/$USER/bin")
