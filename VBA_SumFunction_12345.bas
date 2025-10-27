' VBA Function to calculate the sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range of cells and returns their sum
    SumCells = Application.WorksheetFunction.Sum(rng)
End Function

' Alternative implementation that handles errors
Function SafeSumCells(rng As Range) As Variant
    On Error GoTo ErrorHandler
    SafeSumCells = Application.WorksheetFunction.Sum(rng)
    Exit Function
    
ErrorHandler:
    SafeSumCells = "Error: " & Err.Description
End Function

' Example usage function
Sub ExampleUsage()
    ' Example of how to use the SumCells function
    Dim result As Double
    result = SumCells(Range("A1:A10"))
    MsgBox "The sum of cells A1:A10 is: " & result
End Sub