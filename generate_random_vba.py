import random
import string
import os

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters (letters and digits)
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

def create_vba_file():
    # VBA macro content
    vba_content = '''Attribute VB_Name = "FormatExcelMacro"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (first row)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 255) ' Blue background
        .Font.Color = RGB(255, 255, 255)   ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns (if any) - assuming dates might be in columns with "date" in header
    Dim col As Integer
    For col = 1 To ws.UsedRange.Columns.Count
        If InStr(LCase(Cells(1, col).Value), "date") > 0 Then
            ws.Columns(col).NumberFormat = "mm/dd/yyyy"
        End If
    Next col
    
    ' Format currency columns (if any) - assuming currency might be in columns with "price", "cost", or "amount" in header
    For col = 1 To ws.UsedRange.Columns.Count
        Dim headerText As String
        headerText = LCase(Cells(1, col).Value)
        If InStr(headerText, "price") > 0 Or InStr(headerText, "cost") > 0 Or InStr(headerText, "amount") > 0 Then
            ws.Columns(col).NumberFormat = "$#,##0.00"
        End If
    Next col
    
    MsgBox "Excel sheet formatting completed!", vbInformation, "Format Complete"
End Sub'''

    # Generate random filename
    random_filename = generate_random_vba_filename()
    
    # Write the VBA content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(vba_content)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_vba_file()