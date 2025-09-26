# Save this as create_readme.py and run with Python

readme_content = """
# `Backup tool` — Simple Home Directory Backup Script

A lightweight and interactive Bash script to back up a home directory using `tar` and `pigz` for fast compression.

---

## Features

- Interactive prompts with default values
- Fast compression using `pigz` (multi-core gzip)
- Allows excluding specific folders from the backup
- Automatically creates the destination folder if needed
- Human-readable timestamped backup filenames

---

## Requirements

- Linux / Unix system
- `bash`, `tar`, and `pigz` installed  
  *(Install `pigz` with: `install pigz with your package manager`)*

---

## Usage

Run the script as a normal user:

```bash
./backup.sh
