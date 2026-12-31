#!/usr/bin/env bash
# ============================================================================
# 深圳技术大学教学与教务文档 LaTeX 模板编译脚本（macOS / Linux / Git Bash）
# 用法（在仓库根目录执行）：
#   bash tools/build.sh                  # 编译仓库内全部模板文档
#   bash tools/build.sh 教学大纲         # 仅编译路径匹配关键词的模板
#   bash tools/build.sh --clean          # 清理中间文件后编译全部模板
#   bash tools/build.sh --clean 教学大纲 # 清理并仅重编译指定模板
# ============================================================================

set -euo pipefail

export MKTEXTFM=0
export MKTEXMF=0

TOOLS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
ROOT="$(cd "$TOOLS_DIR/.." && pwd)"
PATH_SEP=":"
TEX_ROOT="$ROOT"
case "${MSYSTEM:-}${OSTYPE:-}" in
  *MINGW*|*MSYS*|*CYGWIN*|*msys*|*cygwin*)
    PATH_SEP=";"
    if command -v cygpath >/dev/null 2>&1; then
      TEX_ROOT="$(cygpath -m "$ROOT")"
    fi
    ;;
esac
export TEXINPUTS="${TEX_ROOT}/template//${PATH_SEP}${TEXINPUTS:-}"
export BSTINPUTS="${TEX_ROOT}/template//${PATH_SEP}${BSTINPUTS:-}"
cd "$ROOT"

DO_CLEAN=0
FILTERS=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --clean|-c)
      DO_CLEAN=1
      ;;
    --help|-h)
      sed -n '2,8p' "$0"
      exit 0
      ;;
    *)
      FILTERS+=("$1")
      ;;
  esac
  shift
done

if [[ "$DO_CLEAN" -eq 1 ]]; then
  bash "$TOOLS_DIR/clean.sh"
fi

build_one_dir() {
  local dir="$1"
  local rel="${dir#"$ROOT/"}"
  printf '>>> 编译 %s ...\n' "$rel"
  (
    cd "$dir"
    if command -v latexmk >/dev/null 2>&1; then
      latexmk -xelatex -silent main.tex
    else
      xelatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error main.tex >/dev/null
      if [[ -f main.aux ]] && grep -q '\\bibdata{' main.aux; then
        bibtex main >/dev/null
        xelatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error main.tex >/dev/null
      fi
      xelatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error main.tex >/dev/null
    fi
  )
}

CATEGORIES=("教学文档" "教研课题" "学生工作" "汇报演示")
MATCHED=0
for cat in "${CATEGORIES[@]}"; do
  [[ -d "$ROOT/$cat" ]] || continue
  for dir in "$ROOT/$cat"/*; do
    [[ -d "$dir" && -f "$dir/main.tex" ]] || continue
    rel="${dir#"$ROOT/"}"
    if [[ "${#FILTERS[@]}" -gt 0 ]]; then
      hit=0
      for f in "${FILTERS[@]}"; do
        if [[ "$rel" == *"$f"* ]]; then
          hit=1
          break
        fi
      done
      [[ "$hit" -eq 1 ]] || continue
    fi
    MATCHED=$((MATCHED + 1))
    build_one_dir "$dir"
  done
done

if [[ "$MATCHED" -eq 0 ]]; then
  printf 'build.sh: 未找到匹配 "%s" 的模板目录。\n' "${FILTERS[*]:-}" >&2
  exit 2
fi

printf 'build.sh: 全部 %d 份模板编译完成。\n' "$MATCHED"
