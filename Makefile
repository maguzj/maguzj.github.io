.PHONY: cv cv-clean

# Run from the repository root. latexmk automatically runs Biber as needed.
cv:
	mkdir -p cv/build output/pdf
	cd cv && LC_ALL=C latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=build cv.tex
	cp cv/build/cv.pdf output/pdf/marcelo-guzman-cv.pdf

# Keeps the intentionally published PDF in output/pdf/ intact.
cv-clean:
	cd cv && LC_ALL=C latexmk -C -outdir=build cv.tex

.PHONY: cv-v2 cv-v2-public cv-v2-private

# Independent version 2; the original cv target and its PDF remain unchanged.
cv-v2: cv-v2-public cv-v2-private

cv-v2-public:
	mkdir -p cv-v2/build output/pdf
	cd cv-v2 && LC_ALL=C latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=build public.tex
	cp cv-v2/build/public.pdf output/pdf/marcelo-guzman-cv-v2-public.pdf

# Private source and output are local-only and excluded from Git.
cv-v2-private:
	test -f cv-v2/private/referees.tex
	mkdir -p cv-v2/build
	cd cv-v2 && LC_ALL=C latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=build private.tex
	cp cv-v2/build/private.pdf cv-v2/private/marcelo-guzman-cv-v2-private.pdf
