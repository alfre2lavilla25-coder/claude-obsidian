#!/bin/sh
# Vigilador: anota cuándo empieza y termina cada agente en ~/.claude/agentes.log
# Solo registra. Siempre termina con 0 para no frenar a ningún agente.
# El registro vive fuera del proyecto para que nunca llegue a Git.

# Si el vigilador también está instalado para todos los proyectos, esa copia
# es la que anota. Así no salen renglones repetidos.
general="$HOME/.claude/hooks/vigilador.sh"
if [ -f "$general" ] && ! [ "$0" -ef "$general" ]; then exit 0; fi

entrada=$(cat | tr '\n' ' ')

campo() {
  printf '%s' "$entrada" |
    sed -nE 's/.*"'"$1"'" *: *"(([^"\\]|\\.)*)".*/\1/p'
}

case $(campo hook_event_name) in
  SubagentStart) estado=EMPEZÓ ;;
  SubagentStop) estado=TERMINÓ ;;
  *) exit 0 ;;
esac

proyecto=$(basename "${CLAUDE_PROJECT_DIR:-$PWD}")
resumen=$(campo last_assistant_message | sed 's/\\n/ /g' | awk '{ print substr($0, 1, 200) }')

umask 077
mkdir -p "$HOME/.claude" 2>/dev/null
printf '%s | %s | %s | %s | %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" \
  "$proyecto" "$(campo agent_type)" "$estado" "$resumen" \
  >> "$HOME/.claude/agentes.log" 2>/dev/null

exit 0
