path_prepend() {
  [ -n "$1" ] || return 0
  [ -d "$1" ] || return 0
  case ":$PATH:" in
    *":$1:"*) ;;
    *) PATH="$1${PATH:+:$PATH}" ;;
  esac
}

path_append() {
  [ -n "$1" ] || return 0
  [ -d "$1" ] || return 0
  case ":$PATH:" in
    *":$1:"*) ;;
    *) PATH="${PATH:+$PATH:}$1" ;;
  esac
}

dotfiles_is_linux_shell() {
  [ "$(uname -s 2>/dev/null)" = "Linux" ]
}

path_prepend "$HOME/bin"
path_prepend "$HOME/.npm-global/bin"
path_prepend "$HOME/.opencode/bin"

if dotfiles_is_linux_shell; then
  java_home="${JAVA_HOME:-/usr/lib/jvm/java-17-openjdk-amd64}"
  android_home="${ANDROID_HOME:-$HOME/Android/Sdk}"

  path_prepend "$android_home/emulator"
  path_prepend "$android_home/platform-tools"
  path_prepend "$android_home/cmdline-tools/latest/bin"
  path_prepend "$java_home/bin"
fi

path_append "$HOME/.local/bin"
path_append "/usr/local/bin"
export PATH
