######################################
############# GENERAL ################
######################################

alias ls='ls --color=auto'
alias lrt='ls -lrt'               # sort by date
alias l.='ls -d .* --color=auto'  # ls only .file
alias mv='mv -i'
alias rm='rm -i'

alias emacs='emacs -nw'       #emacs no graphics
alias tree='tree -L 2'
if (( $+commands[gdu-go] )); then
    alias gdu='gdu-go'
fi

alias cdd='cd `ls -dt */ | head -1`'              # cd the latest directory created
alias cdt='cd ~/TOOLS/'                           # cd the tools directory
alias CDD='cd ${DF_ROOT_PATH}/'                   # cd ditfile directory

alias ipr='ip route | column -t'
alias ips='ip --brief address show'
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'
alias cp='cp -i'
if (( $+commands[bat] )); then
    alias cat='bat -pp'
fi

FIND_LIB() {
    local toolname="$1"
    if [ -z "$toolname" ]; then
        echo "Usage: find_tool_files <toolname>"
        echo "Example: find_tool_files cxi"
        return 1
    fi
    
    echo "--- Searching for ${toolname} files ---"
    echo "Libraries:"
    find /usr/local /opt /usr -type f -name "lib${toolname}*.so*" 2>/dev/null || echo "No lib${toolname}*.so* found"
    echo "Headers:"
    find /usr/local /opt /usr -type f -name "*${toolname}*.h" 2>/dev/null || echo "No *${toolname}*.h found"
    echo ""
}

# alias which='(alias; declare -f) | /usr/bin/which --tty-only --read-alias --read-functions --show-tilde --show-dot' # TODO

# pwd that can take argument : pwd | pwd File1 File2
mypwd() {
  if [ $# -eq 0 ]; then
    command pwd
  else
    for arg in "$@"; do
      if [ -e "$arg" ]; then
        echo "$(realpath "$arg")"
      else
        echo "Pwd error: Invalid arg: $arg"
      fi
    done
  fi
}
alias pwd='mypwd'




#Change directory, even if its a file, then ls...
cd() {
    if [ -f "$1" ]; then
        cd "$(dirname "$1")"
    else
        builtin cd "$@" && echo -n "  --> " && mypwd && ls --color=auto; 
    fi
}


# Print the most recently modified file in the current directory.
_tail_latest_file() {
    local -a files
    files=(./*(.Nom[1]))
    if (( ! ${#files[@]} )); then
        print -u2 -- "No regular files found in the current directory."
        return 1
    fi
    command tail "$@" -v -n +1 "${files[1]}"
}

caca() {
    _tail_latest_file
}

CACA() {
    _tail_latest_file -f
}

# top but only for me
alias TOP="top -u $(whoami)"

# # ex - archive extractor
# # usage: ex <file1> <file2> ...
ex() {
    if [ $# -eq 0 ]; then
        echo "Usage: ex <file> [<file2> ...]"
        return 1
    fi

    for file in "$@"; do
        if [ -f "$file" ]; then
            actual_type=$(file -b "$file")
            expected_type=""
            required_command=""
            extract_command=""

            case "$file" in
                (*.tar.bz2|*.tbz2)
                    expected_type="bzip2 compressed"
                    required_command="tar"
                    extract_command="tar xjf \"$file\""
                    ;;
                (*.tar.gz|*.tgz)
                    expected_type="gzip compressed"
                    required_command="tar"
                    extract_command="tar xzf \"$file\""
                    ;;
                (*.bz2)
                    expected_type="bzip2 compressed"
                    required_command="bunzip2"
                    extract_command="bunzip2 \"$file\""
                    ;;
                (*.rar)
                    expected_type="RAR archive"
                    required_command="unrar"
                    extract_command="unrar x \"$file\""
                    ;;
                (*.gz)
                    expected_type="gzip compressed"
                    required_command="gunzip"
                    extract_command="gunzip \"$file\""
                    ;;
                (*.tar)
                    expected_type="tar archive"
                    required_command="tar"
                    extract_command="tar xf \"$file\""
                    ;;
                (*.zip)
                    expected_type="Zip archive"
                    required_command="unzip"
                    extract_command="unzip \"$file\""
                    ;;
                (*.Z)
                    expected_type="compressed data"
                    required_command="uncompress"
                    extract_command="uncompress \"$file\""
                    ;;
                (*.7z)
                    expected_type="7-zip archive"
                    required_command="7z"
                    extract_command="7z x \"$file\""
                    ;;
                (*.xz|*.tar.xz)
                    expected_type="XZ compressed"
                    required_command="tar"
                    extract_command="tar xJf \"$file\""
                    ;;
                (*)
                    echo "'$file' cannot be extracted via ex()"
                    continue
                    ;;
            esac

            # Check if the required command is available
            if ! command -v "$required_command" > /dev/null; then
                echo "Error: '$required_command' is not installed."
                continue
            fi

            # Check if actual file type matches the expected type
            if [[ "$actual_type" != *"$expected_type"* ]]; then
                echo "Warning: '$file' may not be a valid file (detected type: $actual_type)."
                printf "Do you want to continue extraction? [y/N] "
                read choice
                case "$choice" in
                    y|Y|yes|Yes)
                        ;;
                    *)
                        echo "Skipping extraction of '$file'."
                        continue
                        ;;
                esac
            fi

            # Execute the extraction command
            eval "$extract_command"

        else
            echo "'$file' is not a valid file"
        fi
    done
}




# HPE way
# OLD LOGO alias WHO='whoami ; echo -e "\e[1m\e[38;2;1;169;130m\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\u2584\e[0m\n\e[1m\e[38;2;1;169;130m\u2588\u0020\u0020\u0020\u0020\u0020\u0020\u0020\u0020\u0020\u0020\u0020\u0020\u0020\u2588\u0020\e[0m\n\e[1m\e[38;2;1;169;130m\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\u2580\e[0m\n\e[1mHewlett Packard\e[0m\nEnterprise\n"'
alias WHO='echo -e "\n  \e[97m██      ██  ████████▄▄  ██████████\e[0m\n  \e[97m██      ██  ██      ██  ▀▀        \e[0m\n  \e[97m██████████  ██      ██  \e[38;2;0;169;130m██████████\e[0m\n  \e[97m██      ██  ████████▀▀  \e[38;2;0;169;130m██        \e[0m\n  \e[97m██      ██  ██          \e[38;2;0;169;130m██████████\e[0m\n"'



# User specific aliases and functions

#GREP find in file : GREP . string
GREP () {
        if [[ $# -lt 2 ]]; then
            echo "usage: GREP <dir> <pattern> [params]"
            return 1
        fi
        local target_dir="$1"
        shift

        command grep --color=always -nRHIi --no-messages "${@}" "$target_dir" | column -t -s ":"
}

#FIND find filename : FIND . filename
FIND() {
    find "$1" -iname "*$2*" | GREP_COLOR='1;31' grep --color=always -i "$2"
}


#Look for $1 in all the man pages available on the system
MAN() {
    if (( $# != 1 )); then
        print -u2 -- "Usage: MAN <pattern>"
        return 1
    fi

    local man_paths
    local -a man_dirs
    man_paths=$(manpath) || return
    man_dirs=(${(s/:/)man_paths})
    if (( ! ${#man_dirs[@]} )); then
        print -u2 -- "No manual directories found."
        return 1
    fi
    command grep -rlIi -- "$1" "${man_dirs[@]}"
}

LS ()
{
    if [[ -d "$1" ]]; then
        du -sh "$1";
    else
        if [[ "$1" =~ ^[0-9]+$ ]]; then
            ls --color=auto -h -lS | head -n "$1";
        else
            ls --color=auto -h -lS | head -n 11;
        fi;
    fi
}


# Usage: hist [search_term]
#  - Without arguments, shows the last 30 commands. 
#  - With an argument, searches and displays the last 30 matches.
#  - R emove the first 30 caracters :  778  2024-03-29 17:26:29   ssh -X abc
hist (){
      echo "Max 30 lines : $1"
      if [ $# -eq 0 ]
      then
        history -30 | cut -c 30-
      else
        history | grep --color=always  $1 | tail -n 30
      fi
}
# fi

# CHMOD Function
# Changes the permissions of specified files to 'a+x'.
# Usage:
#   CHMOD pattern1 [pattern2 ...]
# Example:
#   CHMOD my_files_* another_pattern_*
CHMOD() {
    if [ "$#" -eq 0 ]; then
        echo "No files specified. Please provide a file pattern."
        return
    fi

    for file_pattern in "$@"; do
        files=$(ls -tp $file_pattern 2>/dev/null)
        
        if [ -z "$files" ]; then
            echo "No files found matching pattern: $file_pattern"
            continue
        fi

        for file in $files; do
            if [ ! -d "$file" ]; then
                echo "Change $file permissions to a+x? (Y/N): "
                read response
                if [[ "$response" =~ ^[Yy]$ ]]; then
                    chmod a+x "$file"
                    echo "Permissions changed for $file"
                else
                    echo "Permission change aborted for $file."
                fi
            fi
        done
    done
}


# Function: S
# Usage:
#   S [session_name]  - Attach to or create a screen session with the given name.
#                       If no session name is provided, defaults to "MY_SCREEN".
#   S ls              - List all active screen sessions using "screen -ls".
# Description:
#   This function helps manage screen sessions. If a session name is provided,
#   it will attach to an existing session with that name or create a new one if
#   it doesn't exist. If "ls" is provided as an argument, it lists all active
#   screen sessions.

S() {
    # If the first argument is "ls", run "screen -ls"
    if [ "$1" = "ls" ]; then
        screen -ls
        return
    fi

    # If a parameter is provided, use it as the session name; otherwise, use "MY_SCREEN"
    local session_name="${1:-MY_SCREEN}"

    # Check if the session exists
    if screen -list | grep -q "$session_name"; then
        # Attach to the existing session
        screen -x "$session_name"
    else
        # Create a new session with the given or default name
        screen -S "$session_name"
    fi
}


######################################
#############   SSH  ################
######################################
alias ssgre="ssh pourroy@16.16.184.124"
alias sslumi="ssh pourroy@lumi.csc.fi"
