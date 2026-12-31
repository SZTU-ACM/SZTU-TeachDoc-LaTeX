@echo off
setlocal
chcp 65001 >nul

rem ==========================================================================
rem 打包上传 Overleaf 在线平台所需的精简源码压缩包
rem 用法：tools\pack-overleaf.bat
rem 输出：仓库根目录下的 SZTU-TeachDoc-LaTeX-Overleaf.zip
rem ==========================================================================

for %%I in ("%~dp0..") do set "ROOT=%%~fI"
set "OUT_ZIP=%ROOT%\SZTU-TeachDoc-LaTeX-Overleaf.zip"

call "%~dp0clean.bat" >nul
if exist "%OUT_ZIP%" del /f /q "%OUT_ZIP%"

where python >nul 2>nul
if not errorlevel 1 (
  pushd "%ROOT%"
  python -c "import zipfile,pathlib; out=pathlib.Path(r'%OUT_ZIP%'); items=['README.md','LICENSE','template','教学文档','教研课题','学生工作','汇报演示']; zf=zipfile.ZipFile(out,'w',zipfile.ZIP_DEFLATED); [zf.write(f,f.as_posix()) for it in items if pathlib.Path(it).exists() for f in ([pathlib.Path(it)] if pathlib.Path(it).is_file() else sorted(x for x in pathlib.Path(it).rglob('*') if x.is_file())) if not (f.as_posix().endswith('/main.pdf') or f.as_posix().startswith('template/official_documents/') or '/preview_' in f.as_posix())]; zf.close()"
  popd
  echo pack-overleaf.bat: 已生成精简上传包 %OUT_ZIP%
  exit /b 0
)

echo [ERROR] 未检测到 Python，请安装 Python 或在 Git Bash 中执行 bash tools/pack-overleaf.sh。
exit /b 1
