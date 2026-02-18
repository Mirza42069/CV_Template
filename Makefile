.PHONY: all clean

CC = pdflatex

all: cv_en.pdf cv_id.pdf

cv_en.pdf: cv_en.tex
	$(CC) cv_en.tex
	$(CC) cv_en.tex

cv_id.pdf: cv_id.tex
	$(CC) cv_id.tex
	$(CC) cv_id.tex

clean:
	rm -f *.aux *.log *.out *.toc *.fls *.fdb_latexmk *.synctex.gz
