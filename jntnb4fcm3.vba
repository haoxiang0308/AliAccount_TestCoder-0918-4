Function CalcularIVA(importe As Double, tasa_iva As Double) As Double
    ' Esta función calcula el monto del IVA basado en el importe y la tasa de IVA
    ' Parámetros:
    '   importe: El monto sobre el cual se calculará el IVA
    '   tasa_iva: La tasa de IVA (por ejemplo, 0.19 para 19%)
    ' Retorna:
    '   El monto del IVA
    
    CalcularIVA = importe * tasa_iva
End Function

Function CalcularTotalConIVA(importe As Double, tasa_iva As Double) As Double
    ' Esta función calcula el total incluyendo el IVA
    ' Parámetros:
    '   importe: El monto base sin IVA
    '   tasa_iva: La tasa de IVA (por ejemplo, 0.19 para 19%)
    ' Retorna:
    '   El monto total incluyendo el IVA
    
    CalcularTotalConIVA = importe + (importe * tasa_iva)
End Function