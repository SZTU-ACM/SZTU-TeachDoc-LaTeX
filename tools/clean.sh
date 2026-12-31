#!/usr/bin/env bash
# ============================================================================
# 清理仓库内所有 LaTeX 编译中间文件（保留已编译的 main.pdf）
# 用法：
#   bash tools/clean.sh
# ============================================================================

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")/.." && pwd)"
cd "$ROOT"

EXTS=(
  aux bbl bcf blg dvi fdb_latexmk fls hd idx ilg ind loa lof log lot
  nav out run.xml snm spl synctex synctex.gz thm tmp toc vrb xdv
)

FIND_ARGS=()
for i in "${!EXTS[@]}"; do
  if [[ "$i" -gt 0 ]]; then
    FIND_ARGS+=(-o)
  fi
  FIND_ARGS+=(-name "*.${EXTS[$i]}")
done
FIND_ARGS+=(-o -name "*-blx.bib" -o -name "missfont.log" -o -name "*.synctex(busy)")

find "$ROOT" -path "$ROOT/.git" -prune -o -type f \( "${FIND_ARGS[@]}" \) -exec rm -f {} +

printf 'clean.sh: 已清理全部编译中间文件。\n'
