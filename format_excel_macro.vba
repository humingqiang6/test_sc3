Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Set variables for the active sheet
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (first row)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the data range with borders
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    Dim dataRange As Range
    Set dataRange = ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol))
    
    With dataRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format alternate rows with a light gray background
    Dim i As Long
    For i = 2 To lastRow Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Format number columns (if any) with thousand separators
    Dim j As Long
    For j = 1 To lastCol
        If WorksheetFunction.CountA(ws.Columns(j)) > 0 Then
            If IsNumeric(ws.Cells(2, j).Value) And ws.Cells(2, j).Value <> "" Then
                ws.Columns(j).NumberFormat = "#,##0.00"
            End If
        End If
    Next j
    
    ' Add a title to the sheet
    ws.Cells(1, 1).EntireRow.Insert ' Insert a row at the top
    ws.Cells(1, 1).Value = "Formatted Data Report"
    ws.Cells(1, 1).Font.Size = 14
    ws.Cells(1, 1).Font.Bold = True
    ws.Cells(1, 1).HorizontalAlignment = xlCenter
    ws.Cells(1, 1).MergeArea
    
    ' Adjust the width of the merged cells
    ws.Range("A1").Select
    ws.Range("A1").Resize(1, lastCol).Merge
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation
End Sub