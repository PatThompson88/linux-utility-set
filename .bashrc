# .bashrc
PS1='\[\e[33m\][\t]\[\e[1;32m\]\u @ \h \[\e[1;36m\]\w/\[\e[1;32m\] $ \[\e[0m\]'

# Source global definitions
if [ -f /etc/bashrc ]; then
	. /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]
then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
	for rc in ~/.bashrc.d/*; do
		if [ -f "$rc" ]; then
			. "$rc"
		fi
	done
fi
echo "****************************************"
echo "What if i told you, you've been living in a dream"
echo "Hostname:   $HOSTNAME"
echo "Username:  $USER"
echo "Current Working Directory: $PWD"
echo "$(date)"
echo "****************************************"



unset rc
export EDITOR=vim
export VISUAL="$EDITOR"
