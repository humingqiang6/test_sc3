# Excel Sheet Formatting VBA Macro

This repository contains a randomly named VBA macro file that formats an Excel sheet with various formatting options.

## File Description

- `format_excel_440061b324652b3e.bas`: VBA macro module that formats Excel sheets

## Features of the Macro

The macro performs the following formatting operations:
- Formats headers in row 1 with bold text, dark blue background, and white text
- Auto-fits all columns
- Applies alternating row colors for better readability
- Adds borders to the used range
- Formats date columns if dates are detected
- Formats currency columns if keywords like "price", "cost", "amount", or "total" are found in the header

## How to Use

1. Open Excel
2. Press `Alt + F11` to open the VBA editor
3. Go to `File` > `Import File`
4. Select the `format_excel_440061b324652b3e.bas` file
5. Run the `FormatExcelSheet` subroutine to format the active sheet

## Additional Notes

- The `AutoFormatWorkbook` subroutine can be called automatically when opening the workbook
- The macro intelligently detects date and currency columns based on their headers
- Performance is optimized by limiting date detection to the first 10 rows