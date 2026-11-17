.PHONY: cv cv-clean

# Run from the repository root. latexmk automatically runs Biber as needed.
cv:
	mkdir -p cv/build output/pdf
	cd cv && LC_ALL=C latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=build cv.tex
	cp cv/build/cv.pdf output/pdf/marcelo-guzman-cv.pdf

# Keeps the intentionally published PDF in output/pdf/ intact.
cv-clean:
	cd cv && LC_ALL=C latexmk -C -outdir=build cv.tex
