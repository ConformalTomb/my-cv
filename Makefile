# Edit resume.toml, then run `make`. Outputs land in dist/; cv.tex is regenerated for the site build.
# Needs a Python 3.11+ with python-docx; pick another with `make PYTHON=/path/to/python3`.
PYTHON ?= python3

all: build check

build:
	$(PYTHON) build.py

check:
	$(PYTHON) build.py check

# Keyword coverage. Save a job ad as job.txt and run `make match JOB=job.txt` to score against it.
match:
	$(PYTHON) build.py match $(JOB)

.PHONY: all build check match
