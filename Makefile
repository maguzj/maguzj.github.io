.DEFAULT_GOAL := cv
.PHONY: cv cv-public cv-private cv-clean cv-legacy cv-legacy-clean

# The approved public/private design is the maintained CV.
cv: cv-public cv-private

cv-public: cv-v2-public

cv-private: cv-v2-private

# Remove only build products, keeping both final PDFs.
cv-clean:
	cd cv-v2 && LC_ALL=C latexmk -C -outdir=build public.tex private.tex

# Run from the repository root. latexmk automatically runs Biber as needed.
cv-legacy:
	mkdir -p cv/build output/pdf
	cd cv && LC_ALL=C latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=build cv.tex
	cp cv/build/cv.pdf output/pdf/marcelo-guzman-cv.pdf

# Keeps the intentionally published PDF in output/pdf/ intact.
cv-legacy-clean:
	cd cv && LC_ALL=C latexmk -C -outdir=build cv.tex

.PHONY: cv-v2 cv-v2-public cv-v2-private

# Keep the original version-2 command names as compatibility aliases.
cv-v2: cv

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
