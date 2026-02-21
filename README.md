# busy-38-doc-ingest

Optional document and attachment parsing package for Pillowfort attachment intake.

## What this repo is for

This repo keeps document extraction dependencies separate from the core runtime.
Use it when you want:

- `markitdown` text extraction for PDFs and document formats
- OCR fallback for image-based content (`tesseract` + `pytesseract`)
- OCR/PDF preview support in attachment/chunk pipelines

Core runtime remains minimal by default; install these components only when needed.

## Installation (Python)

```bash
cd /path/to/busy-38-doc-ingest
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

If you also want the setup helper that checks OCR binary presence:

```bash
./scripts/setup_attachment_stack.sh
```

You can run the setup helper against a target Busy/Pillowfort checkout:

```bash
./scripts/setup_attachment_stack.sh /home/lynn/projects/busy-38-ongoing
```

## OCR binary requirement

`pytesseract` requires the external `tesseract` binary.
Install it on apt-based systems with:

```bash
sudo apt-get install tesseract-ocr
```

## Security posture note

The parser stack is optional and should be enabled only where document
ingestion is required.

## Version lock

- `markitdown`: text extraction fallback-first for docs and PDFs
- `pytesseract`: optional OCR fallback for images/scans and image PDFs
- `pypdf`: direct PDF text extraction fallback
- `Pillow`: image decoding
