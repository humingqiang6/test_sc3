' VBA function to calculate the sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range and returns the sum of all numeric values in that range
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative function to sum cells passed as individual arguments
Function SumMultipleCells(ParamArray cells() As Variant) As Double
    Dim i As Integer
    Dim total As Double
    
    total = 0
    
    For i = LBound(cells) To UBound(cells)
        If IsNumeric(cells(i)) Then
            total = total + cells(i)
        End If
    Next i
    
    SumMultipleCells = total
End Function