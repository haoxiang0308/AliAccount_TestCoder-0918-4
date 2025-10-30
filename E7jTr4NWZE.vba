Function CalcularIVA(importe As Double, porcentajeIVA As Double) As Double
    ' Esta función calcula el monto del IVA basado en un importe y un porcentaje
    CalcularIVA = importe * (porcentajeIVA / 100)
End Function

Function CalcularTotalConIVA(importe As Double, porcentajeIVA As Double) As Double
    ' Esta función calcula el total incluyendo el IVA
    Dim montoIVA As Double
    montoIVA = CalcularIVA(importe, porcentajeIVA)
    CalcularTotalConIVA = importe + montoIVA
End Function