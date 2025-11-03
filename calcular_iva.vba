Function CalcularIVA(importe As Double, tasaIVA As Double) As Double
    ' Calcula el IVA sobre un importe dado
    ' importe: valor sobre el cual se calcula el IVA
    ' tasaIVA: porcentaje de IVA (por ejemplo, 0.19 para 19%)
    
    Dim iva As Double
    iva = importe * tasaIVA
    CalcularIVA = iva
End Function

Function CalcularTotalConIVA(importe As Double, tasaIVA As Double) As Double
    ' Calcula el total incluyendo el IVA
    ' importe: valor base sin IVA
    ' tasaIVA: porcentaje de IVA (por ejemplo, 0.19 para 19%)
    
    Dim total As Double
    total = importe + (importe * tasaIVA)
    CalcularTotalConIVA = total
End Function