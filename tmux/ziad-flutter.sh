#!/bin/bash
# Script: start_flutter_tmux.sh
# Deskripsi: Membuat tmux session untuk workflow Flutter (nvim + flutter run + git)

SESSION="ziad"
PROJECT_DIR=~/projects/ziad_v2_flutter

# Cek apakah session sudah ada
tmux has-session -t $SESSION 2>/dev/null
if [ $? != 0 ]; then
  # 1️⃣ Buat session baru dan buka nvim
  tmux new-session -d -s $SESSION -n nvim "cd $PROJECT_DIR && nvim ."

  # 2️⃣ Buat window kedua: run_git
  tmux new-window -t $SESSION:1 -n run_git "cd $PROJECT_DIR && flutter run"
fi

# 4️⃣ Attach ke session
tmux attach -t $SESSION
