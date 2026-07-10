#!/bin/sh

remake() {
  echo "Rebuilding $1..."
  cd "$HOME/suckless/$1" || return 1 
  make clean && make && sudo make install
}

if [ $# -eq 0 ]; then 
  set -- dwm st dmenu slstatus
fi

for project in "$@"; do
  remake "$project"
done
