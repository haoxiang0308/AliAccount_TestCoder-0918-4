' VBA Function to calculate the sum of cells
Function SumCells(rng As Range) As Double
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

' Alternative VBA Subroutine that can be used to calculate and display the sum
Sub CalculateSum()
    Dim rng As Range
    Dim result As Double
    
    ' Example usage - you can modify this to select a specific range
    Set rng = Selection ' Uses currently selected cells
    result = SumCells(rng)
    
    MsgBox "The sum of the selected cells is: " & result
End Sub