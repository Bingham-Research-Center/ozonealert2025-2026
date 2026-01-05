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
../scripts/publish-outlook.sh "YYYYMMDD HH:MM am/pm MST" my-outlook.md
```

**Example:**
```bash
../scripts/publish-outlook.sh "20260105 02:30 pm MST" my-outlook.md
```

This creates `outlook_20260105_1430.md` on the website.

### 3. Verify

The 5-minute scanning script will pick it up automatically. Check the website to confirm it appears.

## Date/Time Format Rules

- **Format:** `YYYYMMDD HH:MM am/pm MST/MDT`
- **Use quotes** around the date/time
- **12-hour format** with am/pm
- **Space between** date, time, am/pm, and timezone
- **Examples:**
  - `"20260105 02:30 pm MST"`
  - `"20260714 11:00 am MDT"`
  - `"20260315 09:45 am MST"`

## What the Script Does

1. Checks your markdown file exists
2. Validates the date/time format
3. Converts to 24-hour format (2:30 pm → 1430)
4. Creates proper filename: `outlook_YYYYMMDD_HHMM.md`
5. Copies to `/var/www/ubair-website/public/api/static/outlooks/`
6. Sets ownership to `www-data` (web server user)
7. Sets read permissions for the website

## Common Issues

**"Permission denied"** - You'll be prompted for sudo password. Enter it.

**"Source file not found"** - Make sure you're in the `outlooks/` directory or provide the full path to your markdown file.

**"Invalid datetime format"** - Check your date/time string matches the format exactly. Common mistakes:
  - Missing quotes around date/time
  - Using 24-hour format instead of am/pm
  - Missing spaces between components
  - Wrong order of components

**Outlook doesn't appear on website** - Wait 5 minutes for the scanning script. Check the filename was created correctly.

## Tips

- Keep draft outlooks in `outlooks/` folder - they won't appear on the website
- Only published files (copied by the script) appear on the website
- Use lowercase for am/pm (script accepts both)
- MST for winter, MDT for summer
- You can publish from anywhere by providing full paths, but easiest from `outlooks/` folder
