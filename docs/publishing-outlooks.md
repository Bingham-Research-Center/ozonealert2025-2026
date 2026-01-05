# Publishing Outlooks to BasinWx

## Quick Start

1. Write your outlook in the `outlooks/` folder using vim or any text editor
2. When ready, run the publish script with the date/time
3. The script copies it to the website with the correct name and permissions

## Step-by-Step

### 1. Write Your Outlook

```bash
cd ~/OzoneAlert2025-2026/outlooks
vim my-outlook.md
```

Write your content, save, and exit.

### 2. Publish to Website

```bash
../scripts/publish-outlook.sh YYYYMMDDHHMM my-outlook.md
```

**Example:**
```bash
../scripts/publish-outlook.sh 202601051430 my-outlook.md
```

This creates `outlook_20260105_1430.md` on the website.

### 3. Verify

The 5-minute scanning script will pick it up automatically. Check the website to confirm it appears.

## Date/Time Format Rules

- **Format:** `YYYYMMDDHHMM` (12 digits, 24-hour time)
- **No spaces or special characters**
- **24-hour time format** (00-23 for hours)
- **Examples:**
  - `202601051430` (Jan 5, 2026 at 2:30 PM)
  - `202607141100` (Jul 14, 2026 at 11:00 AM)
  - `202603150945` (Mar 15, 2026 at 9:45 AM)

## What the Script Does

1. Checks your markdown file exists
2. Validates the date/time format (12 digits)
3. Extracts date and time components
4. Creates proper filename: `outlook_YYYYMMDD_HHMM.md`
5. Copies to `/var/www/ubair-website/public/api/static/outlooks/`
6. Sets ownership to `www-data` (web server user)
7. Sets read permissions for the website

## Common Issues

**"Permission denied"** - You'll be prompted for sudo password. Enter it.

**"Source file not found"** - Make sure you're in the `outlooks/` directory or provide the full path to your markdown file.

**"Invalid datetime format"** - Check your date/time matches the format exactly. Common mistakes:
  - Not exactly 12 digits
  - Using spaces or colons
  - Hour not in 24-hour format (00-23)
  - Wrong order (must be YYYYMMDDHHMM)

**Outlook doesn't appear on website** - Wait 5 minutes for the scanning script. Check the filename was created correctly.

## Tips

- Keep draft outlooks in `outlooks/` folder - they won't appear on the website
- Only published files (copied by the script) appear on the website
- All times are in local 24-hour format (no timezone needed)
- Use `date +%Y%m%d%H%M` to get current timestamp in correct format
- You can publish from anywhere by providing full paths, but easiest from `outlooks/` folder
