# pdf2md

Converts PDF files to Markdown using the Gemini API.

## Project Files

- `pdf2md.py`: Main conversion script.
- `setup.sh`: Setup helper for API key configuration and command installation.

## Dependencies

System dependencies:
- Python 3.8 or later.
- Bash.
- Coreutils (`install` command).
- Internet access to call the Gemini API.

## Installation

1. Enter the project directory.
2. Run the setup script:

```bash
bash setup.sh
```

The `setup.sh` script:
- Prompts for the API key in the terminal.
- Stores `MY_GEMINI_API_KEY` in the active shell rc file.
- Installs the `pdf2md` command in `/usr/local/bin` if writable.
- Falls back to `~/.local/bin` when `/usr/local/bin` is not writable.

If installation uses `~/.local/bin` and it is not in `PATH`, add this line to your rc file:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

## Usage

Direct script usage:

```bash
python3 pdf2md.py <input.pdf> [output.md]
```

Installed command usage:

```bash
pdf2md <input.pdf> [output.md]
```

Behavior:
- `input.pdf`: Input PDF file path.
- `output.md`: Optional output file path. If omitted, the script uses the input filename with `.md`.

## Examples

```bash
python3 pdf2md.py document.pdf
python3 pdf2md.py document.pdf output.md
pdf2md document.pdf
pdf2md document.pdf output.md
```

## Notes

- `MY_GEMINI_API_KEY` must be set for API requests to work.
- Open a new terminal or reload your shell session after rc file changes.
