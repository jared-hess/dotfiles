have_cmd() {
  command -v "$1" >/dev/null 2>&1
}

dotfiles_is_linux_shell() {
  [ "$(uname -s 2>/dev/null)" = "Linux" ]
}

if have_cmd nvim; then
  export EDITOR='nvim'
  export VISUAL='nvim'
else
  export EDITOR='vim'
  export VISUAL='vim'
fi

export DEFAULT_USER='jared.hess'

if dotfiles_is_linux_shell; then
  export JAVA_HOME="/usr/lib/jvm/java-17-openjdk-amd64"
  export ANDROID_HOME="$HOME/Android/Sdk"
  export ANDROID_SDK_ROOT="$ANDROID_HOME"
fi
