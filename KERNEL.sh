#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
MEM="$ROOT_DIR/MEMORIA/P41NT"
mkdir -p "$MEM"

show_help() {
  cat <<'HELP'

  ajuda          - mostra esta lista
  p41nt          - abre a app de pintura
  ia             - fala com o Andy, usando Ollama e llama3.2
  ficheiros      - lista os desenhos guardados
  ver NOME       - mostra um desenho guardado
  apagar NOME    - apaga um desenho (pede confirmacao)
  memoria        - mostra o uso da memoria
  data           - mostra data e hora
  limpar         - limpa o ecra
  reiniciar      - reinicia o sistema
  sair           - desliga o sistema
HELP
}

valid_name() {
  [[ "$1" =~ ^[[:alnum:]_-]+$ ]]
}

while true; do
  input=''
  read -r -p '4ndr01d3000> ' input || break
  read -r command args <<< "$input"
  [[ -n "${command:-}" ]] || continue

  case "${command,,}" in
    ajuda)
      show_help
      ;;
    ficheiros)
      find "$MEM" -maxdepth 1 -type f -name '*.p41' -printf '%f\n' | sort
      ;;
    ver)
      if ! valid_name "${args:-}"; then
        echo "Uso: ver NOME (letras, numeros, _ ou -)."
      elif [[ ! -f "$MEM/$args.p41" ]]; then
        echo "Ficheiro nao encontrado."
      else
        cat -- "$MEM/$args.p41"
      fi
      ;;
    apagar)
      if ! valid_name "${args:-}"; then
        echo "Uso: apagar NOME (letras, numeros, _ ou -)."
      elif [[ ! -f "$MEM/$args.p41" ]]; then
        echo "Ficheiro nao encontrado."
      else
        answer=''
        read -r -p "Apagar $args? (s/n) " answer || true
        if [[ "${answer,,}" == s ]]; then
          rm -- "$MEM/$args.p41"
          echo "Apagado."
        fi
      fi
      ;;
    memoria)
      echo "Memoria: $MEM"
      du -sh -- "$MEM"
      ;;
    p41nt)
      "$ROOT_DIR/P41NT.sh"
      ;;
    ia)
      if ! command -v python3 >/dev/null 2>&1; then
        echo "Erro: instala o Python 3 para iniciar o Andy."
      else
        python3 "$ROOT_DIR/AI.py"
      fi
      ;;
    data)
      date '+%Y-%m-%d %H:%M:%S %Z'
      ;;
    limpar)
      clear || true
      ;;
    reiniciar)
      exec "$ROOT_DIR/boot.sh"
      ;;
    sair)
      break
      ;;
    *)
      echo "Comando desconhecido: $command (escreve \"ajuda\")"
      ;;
  esac
done

echo "4ndr01d3000 desligado. Ate breve!"
