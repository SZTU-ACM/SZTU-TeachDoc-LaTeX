@echo off
setlocal
chcp 65001 >nul

rem ==========================================================================
rem 清理仓库内所有 LaTeX 编译中间文件（保留已编译的 main.pdf）
rem 用法：tools\clean.bat
rem ==========================================================================

for %%I in ("%~dp0..") do set "ROOT=%%~fI"

for %%E in (aux bbl bcf blg dvi fdb_latexmk fls hd idx ilg ind loa lof log lot nav out run.xml snm spl synctex synctex.gz thm tmp toc vrb xdv) do (
  for /r "%ROOT%" %%F in (*.%%E) do del /f /q "%%F" >nul 2>nul
)
for /r "%ROOT%" %%F in (*-blx.bib missfont.log) do del /f /q "%%F" >nul 2>nul

echo clean.bat: 已清理全部编译中间文件。
endlocal
