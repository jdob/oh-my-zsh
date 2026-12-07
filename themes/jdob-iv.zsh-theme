# Load colors and create aliases
autoload -U colors zsh/terminfo # Used in the colour alias below
colors
setopt prompt_subst

eval PR_BOLD="%{$terminfo[bold]%}"
for color in RED GREEN YELLOW BLUE MAGENTA CYAN WHITE; do
  eval PR_$color='%{$fg[${(L)color}]%}'
  eval PR_LIGHT_$color='%{$PR_BOLD%}%{$fg[${(L)color}]%}'
done
eval PR_NO_COLOR="%{$terminfo[sgr0]%}"

# Custom Colors
# List color values with either of these:
#  spectrum_ls
#  for code in {000..255}; do print -P -- "$code: %F{$code}Color%f"; done
export PR_PUMPKIN="%F{208}"
export PR_PURPLE="%F{099}"
export PR_VIOLET="%F{093}"
export PR_LIME="%F{118}"
export PR_SOFT_BLUE="%F{027}"
export PR_SNOW="%F{038}"
export PR_SUSE_DARK="%F{034}"
export PR_SUSE_LIGHT="%F{040}"
export PR_MISTS="%F{048}"
export PR_PETALS="%F{213}"
export PR_LEMON="%F{227}"
export PR_RICH_PURPLE="%F{129}"
export PR_RICH_GREEN="%F{082}"
export PR_ROSE="%F{198}"
export PR_RICH_RED="%F{196}"
export PR_BRIGHT_WHITE="%F{231}"

# Themes
function omz-warlock {
  C_BORDER=%{$PR_PURPLE%}
  C_TEXT=%{$PR_LIME%}

  export COLOR_BORDER=$C_BORDER
  export COLOR_VENV=$C_TEXT
  export COLOR_CWD=$C_TEXT
  export COLOR_GIT=$C_TEXT
  export COLOR_EXTRA=$C_TEXT
}

function omz-monk {
  C_BORDER=%{$PR_MISTS%}
  C_TEXT=%{$PR_PETALS%}

  export COLOR_BORDER=$C_BORDER
  export COLOR_VENV=$C_TEXT
  export COLOR_CWD=$C_TEXT
  export COLOR_GIT=$C_TEXT
  export COLOR_EXTRA=$C_TEXT
}

function omz-mardi-gras {
  export COLOR_BORDER=%{$PR_RICH_PURPLE%}
  export COLOR_CWD=%{$PR_RICH_GREEN%}
  export COLOR_GIT=%{$PR_LEMON%}
  export COLOR_VENV=%{$PR_ROSE%}
  export COLOR_EXTRA=%{$PR_RICH_GREEN%}
}

function omz-mushroom {
  export COLOR_BORDER=%{$PR_RICH_RED%}
  export COLOR_CWD=%{$PR_BRIGHT_WHITE%}
  export COLOR_GIT=%{$PR_BRIGHT_WHITE%}
  export COLOR_VENV=%{$PR_BRIGHT_WHITE%}
  export COLOR_EXTRA=%{$PR_BRIGHT_WHITE%}
}

function omz-bowser {
  export COLOR_BORDER="%F{220}"
  export COLOR_CWD="%F{040}"
  export COLOR_GIT=%{$COLOR_CWD%}
  export COLOR_VENV="%F{009}"
  export COLOR_EXTRA=%{$COLOR_CWD%}
}

function omz-knicks {
  C_BORDER="%F{033}"  
  C_TEXT="%F{208}"

  export COLOR_BORDER=$C_BORDER
  export COLOR_VENV=$C_TEXT
  export COLOR_CWD=$C_TEXT
  export COLOR_GIT=$C_TEXT
  export COLOR_EXTRA=$C_TEXT
}

function omz-seaside {
  C_BORDER="%F{215}"  
  C_TEXT="%F{043}"

  export COLOR_BORDER=$C_BORDER
  export COLOR_VENV=$C_TEXT
  export COLOR_CWD=$C_TEXT
  export COLOR_GIT=$C_TEXT
  export COLOR_EXTRA=$C_TEXT
}

function omz-splatoon {
  C_BORDER="%F{027}"  
  C_TEXT="%F{190}"

  export COLOR_BORDER=$C_BORDER
  export COLOR_VENV=$C_TEXT
  export COLOR_CWD=$C_TEXT
  export COLOR_GIT=$C_TEXT
  export COLOR_EXTRA=$C_TEXT
}

function omz-halloween {
  C_BORDER="%F{099}"  
  C_TEXT="%F{214}"

  export COLOR_BORDER=$C_BORDER
  export COLOR_VENV=$C_TEXT
  export COLOR_CWD=$C_TEXT
  export COLOR_GIT=$C_TEXT
  export COLOR_EXTRA=$C_TEXT
}

function omz-pumpkin {
  C_BORDER="%F{208}"  
  C_TEXT_INNER="%F{034}"
  C_TEXT_OUTER="%F{112}"

  export COLOR_BORDER=$C_BORDER
  export COLOR_VENV=$C_TEXT_INNER
  export COLOR_CWD=$C_TEXT_OUTER
  export COLOR_GIT=$C_TEXT_INNER
  export COLOR_EXTRA=$C_TEXT_OUTER
}

function omz-dracula {
  C_BORDER="%F{242}"  
  C_TEXT_INNER="%F{254}"
  C_TEXT_OUTER="%F{009}"

  export COLOR_BORDER=$C_BORDER
  export COLOR_VENV=$C_TEXT_INNER
  export COLOR_CWD=$C_TEXT_OUTER
  export COLOR_GIT=$C_TEXT_INNER
  export COLOR_EXTRA=$C_TEXT_OUTER
}

function omz-thanksgiving {
  C_BORDER="%F{094}"
  
  export COLOR_BORDER=$C_BORDER
  export COLOR_CWD="%F{009}"
  export COLOR_VENV="%F{184}"
  export COLOR_GIT="%F{208}"
  export COLOR_EXTRA="%F{223}"
}

function omz-xmas-1 {
  C_BORDER="%F{070}"
  C_TEXT="%F{009}"

  export COLOR_BORDER=$C_BORDER
  export COLOR_VENV=$C_TEXT
  export COLOR_CWD=$C_TEXT
  export COLOR_GIT=$C_TEXT
  export COLOR_EXTRA=$C_TEXT
}


# Set the colors so they can be overridden in .zshrc
if [ -z "$COLOR_BORDER" ]; then
  COLOR_BORDER=%{$PR_LIGHT_BLUE%}
fi
if [ -z "$COLOR_USER" ]; then
  COLOR_USER=%{$PR_LIGHT_CYAN%}
fi
if [ -z "$COLOR_HOST" ]; then
  COLOR_HOST=%{$PR_LIGHT_MAGENTA%}
fi
if [ -z "$COLOR_CWD" ]; then
  COLOR_CWD=%{$PR_LIGHT_RED%}
fi
if [ -z "$COLOR_GIT" ]; then
  COLOR_GIT=%{$PR_YELLOW%}
fi
if [ -z "$COLOR_VENV" ]; then
  COLOR_VENV=%{$PR_BLUE%}
fi
if [ -z "$COLOR_EXTRA" ]; then
  COLOR_EXTRA=%{$PR_CYAN%}
fi
if [ -z "$COLOR_RETURN" ]; then
  COLOR_RETURN=%{$PR_LIGHT_RED%}
fi

# Git
ZSH_THEME_GIT_PROMPT_PREFIX=""
ZSH_THEME_GIT_PROMPT_SUFFIX=""
ZSH_THEME_GIT_PROMPT_CLEAN=" %{$PR_LIGHT_GREEN%}✔%{$COLOR_GIT%}"
ZSH_THEME_GIT_PROMPT_ADDED=" %{$PR_LIGHT_ORANGE%}✜%{$COLOR_GIT%}"
ZSH_THEME_GIT_PROMPT_DIRTY=" %{$PR_LIGHT_RED%}✘%{$COLOR_GIT%}"

# Virtual Environments
function virtualenv_info {
  [ $VIRTUAL_ENV ] && echo `basename $VIRTUAL_ENV`
}

# Node.js Version
function nodejs_info {
  [ $NVM_BIN ] && echo "$NVM_BIN" | awk -F'/' '{print $(NF-1)}'
}

# Kubernetes Config File
function kubeconfig {
  [ $KUBECONFIG ] && echo `basename $KUBECONFIG`
}

# Pieces to be used in the prompts
local top_leader='%{$COLOR_BORDER%}╭─'
local current_dir='%{$PR_NO_COLOR%}%{$COLOR_CWD%}[%~]%{$PR_NO_COLOR%}%{$COLOR_BORDER%}'
local git_branch='%{$PR_NO_COLOR%}%{$COLOR_GIT%}[$(git_prompt_info)%{$COLOR_GIT%}]%{$PR_NO_COLOR%}%{$COLOR_BORDER%}'
local kube='%{$PR_NO_COLOR%}%{$COLOR_VENV%}[$(kubeconfig)]%{$PR_NO_COLOR%}%{$COLOR_BORDER%}'
local venv='%{$PR_NO_COLOR%}%{$COLOR_VENV%}[$(virtualenv_info)]%{$PR_NO_COLOR%}%{$COLOR_BORDER%}'
local extra='%{$PR_NO_COLOR%}%{$COLOR_EXTRA%}[$EXTRA_ENV]%{$PR_NO_COLOR%}%{$COLOR_BORDER%}'
local bottom_leader='╰─%{$PR_NO_COLOR%}'
local prompt='%{$COLOR_BORDER%}➤ %{$PR_NO_COLOR%}'
local return_code="%(?..%{$COLOR_RETURN%}%? ↵%{$PR_NO_COLOR%})"


# local user='%{$PR_NO_COLOR%}%{$COLOR_USER%}%n%{$PR_NO_COLOR%}%{$COLOR_BORDER%}'
# local host='%{$PR_NO_COLOR%}%{$COLOR_HOST%}%M%{$PR_NO_COLOR%}%{$COLOR_BORDER%}'

# Assemble the prompts
# PROMPT="${top_leader}[${user}]─[${host}]─[${current_dir}]─[${git_branch}]─●
# PROMPT="${top_leader}[${host}]─[${current_dir}]─[${git_branch}]─[${venv}]─●
# PROMPT="${top_leader}${current_dir}─${git_branch}─${venv}─●

PROMPT="${top_leader}${host}─${current_dir}─${git_branch}─${venv}─${extra}─●
${bottom_leader}${prompt}%{$PR_NO_COLOR%}"

RPS1="${return_code}"
