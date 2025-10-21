# Email Regex Perl Script

This repository contains a Perl script that uses regular expressions to find email addresses in text.

## The Script

The file `email_regex_3768.pl` contains:

- A function `find_emails()` that takes a text string as input and returns an array of email addresses found using regex
- A regex pattern `/[\w\.\-]+@[\w\-]+(?:\.[\w\-]+)/g` to match email addresses
- Example usage demonstrating how the function works
- Support for reading from STDIN with the `--stdin` argument

## Regex Pattern Explanation

The pattern `[\w\.\-]+@[\w\-]+(?:\.[\w\-]+)` matches:

- `[\w\.\-]+` - One or more word characters, dots, or hyphens (for the local part of the email)
- `@` - Literal @ symbol
- `[\w\-]+` - One or more word characters or hyphens (for the domain name)
- `(?:\.[\w\-]+)` - Non-capturing group for the domain extension (e.g., .com, .org)

## Usage

```bash
perl email_regex_3768.pl
```

Or to process input from STDIN:

```bash
echo "Contact us at support@example.com" | perl email_regex_3768.pl --stdin
```