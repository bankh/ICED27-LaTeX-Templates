# Build with XeLaTeX + biber so the real Times New Roman / Trebuchet MS fonts
# are used. On WSL the Windows fonts are picked up from C:\Windows\Fonts.
$pdf_mode = 5;          # xelatex
$bibtex_use = 2;        # run biber
@default_files = ('main.tex');
if (-d '/mnt/c/Windows/Fonts') {
  $ENV{OSFONTDIR} = '/mnt/c/Windows/Fonts//' . ($ENV{OSFONTDIR} ? ':' . $ENV{OSFONTDIR} : '');
}
