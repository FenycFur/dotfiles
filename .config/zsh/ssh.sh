# SSH Authentication
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
# Per-machine key convention: ~/.ssh/<user>_<hostname> (override by exporting SSH_DEFAULT_KEY earlier)
: ${SSH_DEFAULT_KEY:=$HOME/.ssh/${USER}_${HOST%%.*}}
if [[ -o interactive ]]; then
    ssh-add -l >/dev/null 2>&1
    case $? in
        1) if [[ -f $SSH_DEFAULT_KEY ]]; then
               echo "ssh-agent: no keys loaded."
           else
               echo "ssh-agent: no keys loaded, and $SSH_DEFAULT_KEY not found on this machine."
           fi ;;
        2) echo "ssh-agent: not reachable at $SSH_AUTH_SOCK (systemctl --user status ssh-agent)" ;;
    esac
fi

# Run: ssh-add ${SSH_DEFAULT_KEY/#$HOME/~}
# It is also added on first ssh

