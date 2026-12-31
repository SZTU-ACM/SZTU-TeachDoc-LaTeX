#!/usr/bin/env bash
# ============================================================================
# 打包上传 Overleaf 在线平台所需的精简源码压缩包
# 用法：
#   bash tools/pack-overleaf.sh
# 输出：
#   仓库根目录下的 SZTU-TeachDoc-LaTeX-Overleaf.zip
# ============================================================================

set -euo pipefail

TOOLS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
ROOT="$(cd "$TOOLS_DIR/.." && pwd)"
OUT_ZIP="$ROOT/SZTU-TeachDoc-LaTeX-Overleaf.zip"

bash "$TOOLS_DIR/clean.sh" >/dev/null
rm -f "$OUT_ZIP"

cd "$ROOT"
if command -v python3 >/dev/null 2>&1; then
  python3 - "$OUT_ZIP" <<'PY'
import sys, zipfile
from pathlib import Path

out = Path(sys.argv[1])
items = ["README.md", "LICENSE", "template", "教学文档", "教研课题", "学生工作", "汇报演示"]
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as zf:
    for item in items:
        p = Path(item)
        if not p.exists():
            continue
        files = [p] if p.is_file() else sorted(x for x in p.rglob("*") if x.is_file())
        for f in files:
            rel = f.as_posix()
            if rel.endswith("/main.pdf") or rel.startswith("template/official_documents/") or "/preview_" in rel:
                continue
            zf.write(f, rel)
PY
elif command -v zip >/dev/null 2>&1; then
  zip -qr -UN=UTF8 "$OUT_ZIP" README.md LICENSE template 教学文档 教研课题 学生工作 汇报演示 \
    -x '*/main.pdf' 'template/official_documents/*' 'template/assets/preview_*.jpg'
else
  printf 'pack-overleaf.sh: 未找到 python3 或 zip，无法生成压缩包。\n' >&2
  exit 1
fi

printf 'pack-overleaf.sh: 已生成精简上传包 %s\n' "$OUT_ZIP"
