.PHONY: all clean

CC = pdflatex
DIR = examples

all: $(DIR)/cv_en.pdf $(DIR)/cv_id.pdf

$(DIR)/cv_en.pdf: $(DIR)/cv_en.tex
	cd $(DIR) && $(CC) cv_en.tex && $(CC) cv_en.tex

$(DIR)/cv_id.pdf: $(DIR)/cv_id.tex
	cd $(DIR) && $(CC) cv_id.tex && $(CC) cv_id.tex

clean:
	cd $(DIR) && rm -f *.aux *.log *.out *.toc *.fls *.fdb_latexmk *.synctex.gz
