# Build PDFs for the main resume and ISC version using the Eisvogel template

PANDOC = pandoc
TEMPLATE = eisvogel.latex
PDF_ENGINE = xelatex

MAIN_MD = README.md
ISC_MD = resume_isc_2026.md

MAIN_PDF = resume.pdf
ISC_PDF = resume_isc_2026.pdf

COMMON_OPTS = \
	--from markdown \
	--template=$(TEMPLATE) \
	--pdf-engine=$(PDF_ENGINE) \
	-V colorlinks=true \
	-V linkcolor=default-urlcolor \
	-V urlcolor=default-urlcolor \
	-V citecolor=default-citecolor \
	-V mainfont="DejaVu Sans" \
	-V fontsize=10pt \
	-V geometry:margin=0.7in

.PHONY: all clean

all: $(MAIN_PDF) $(ISC_PDF)

$(MAIN_PDF): $(MAIN_MD) $(TEMPLATE)
	cat $(MAIN_MD) | sed 's/ username on the UCSD domain /@/g' | $(PANDOC) $(COMMON_OPTS) -o $@

$(ISC_PDF): $(ISC_MD) $(TEMPLATE)
	cat $(ISC_MD) | $(PANDOC) $(COMMON_OPTS) -o $@

clean:
	rm -f $(MAIN_PDF) $(ISC_PDF)
