# ai: type a request in plain words at the prompt and press Alt+A (see ~/.local/bin/ai)
if [[ $- == *i* ]]; then
  _ai_line() { [[ -n $READLINE_LINE && $READLINE_LINE != "ai "* ]] && READLINE_LINE="ai ${READLINE_LINE@Q}"; READLINE_POINT=${#READLINE_LINE}; }
  bind -x '"\C-x\C-a": _ai_line'
  bind '"\ea": "\C-x\C-a\C-m"'
fi
