#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DIR="$ROOT_DIR/MEMORIA/P41NT"
mkdir -p "$DIR"
brush='#'
brushes=('#' '*' '@' 'o' '+')
rows=()

new_canvas() {
  rows=()
  for _ in {1..8}; do
    rows+=('................')
  done
}

valid_name() {
  [[ "$1" =~ ^[[:alnum:]_-]+$ ]]
}

draw_canvas() {
  clear || true
  printf '===== P41NT =====   pincel: %s\n\n' "$brush"
  printf '     0123456789012345\n'
  for i in "${!rows[@]}"; do
    printf ' %2d  %s\n' "$((i + 1))" "${rows[$i]}"
  done
  cat <<'HELP'

 X Y        pintar na coluna X (0-15), linha Y (1-8)
 E X Y      apagar
 B 1-5      escolher pincel (# * @ o +)
 NOVO       tela limpa
 LISTA      desenhos guardados
 GUARDAR N  guardar
 ABRIR N    abrir
 SAIR       voltar ao sistema
HELP
}

show_error() {
  echo "Comando ou valor invalido."
  read -r -p 'Pressiona Enter para continuar. ' _ || true
}

new_canvas
while true; do
  draw_canvas
  input=''
  read -r -p 'P41NT> ' input || break
  read -r -a parts <<< "$input"
  [[ ${#parts[@]} -gt 0 ]] || continue
  command="${parts[0],,}"

  case "$command" in
    sair)
      exit 0
      ;;
    novo)
      new_canvas
      ;;
    b)
      if [[ ${#parts[@]} -eq 2 && "${parts[1]:-}" =~ ^[1-5]$ ]]; then
        brush="${brushes[$((${parts[1]} - 1))]}"
      else
        show_error
      fi
      ;;
    lista)
      find "$DIR" -maxdepth 1 -type f -name '*.p41' -printf '%f\n' | sort
      read -r -p 'Pressiona Enter para continuar. ' _ || true
      ;;
    guardar)
      if [[ ${#parts[@]} -ne 2 ]] || ! valid_name "${parts[1]}"; then
        show_error
      else
        printf '%s\n' "${rows[@]}" > "$DIR/${parts[1]}.p41"
        echo "Guardado em memoria: ${parts[1]}.p41"
        read -r -p 'Pressiona Enter para continuar. ' _ || true
      fi
      ;;
    abrir)
      if [[ ${#parts[@]} -ne 2 ]] || ! valid_name "${parts[1]}"; then
        show_error
      elif [[ ! -f "$DIR/${parts[1]}.p41" ]]; then
        echo "Desenho nao encontrado."
        read -r -p 'Pressiona Enter para continuar. ' _ || true
      else
        loaded=()
        mapfile -t loaded < "$DIR/${parts[1]}.p41"
        valid_canvas=true
        if [[ ${#loaded[@]} -ne 8 ]]; then
          valid_canvas=false
        else
          for row in "${loaded[@]}"; do
            if [[ ! "$row" =~ ^[.#*@o+]{16}$ ]]; then
              valid_canvas=false
              break
            fi
          done
        fi
        if [[ "$valid_canvas" == true ]]; then
          rows=("${loaded[@]}")
        else
          echo "O ficheiro nao contem um desenho P41NT valido."
          read -r -p 'Pressiona Enter para continuar. ' _ || true
        fi
      fi
      ;;
    e|[0-9]*)
      if [[ "$command" == e ]]; then
        x="${parts[1]:-}"
        y="${parts[2]:-}"
        symbol='.'
        expected=3
      else
        x="${parts[0]}"
        y="${parts[1]:-}"
        symbol="$brush"
        expected=2
      fi
      if [[ ${#parts[@]} -ne $expected || ! "$x" =~ ^[0-9]+$ || ! "$y" =~ ^[0-9]+$ ]]; then
        show_error
        continue
      fi
      x=$((10#$x))
      y=$((10#$y))
      if (( x > 15 || y < 1 || y > 8 )); then
        show_error
        continue
      fi
      row_index=$((y - 1))
      rows[$row_index]="${rows[$row_index]:0:x}${symbol}${rows[$row_index]:x+1}"
      ;;
    *)
      show_error
      ;;
  esac
done
