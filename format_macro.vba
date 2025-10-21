Attribute VB_Name = "FormatSheetMacro"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Set headers row formatting
    With Range("1:1")
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Cells.EntireColumn.AutoFit
    
    ' Format any numbers in the sheet
    Dim cell As Range
    For Each cell In UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            ' Format numbers with 2 decimal places
            cell.NumberFormat = "#,##0.00"
        End If
    Next cell
    
    ' Add borders to used range
    With UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = xlAutomatic
    End With
    
    ' Format date columns if any are detected
    Dim col As Range
    For Each col In UsedRange.Columns
        If IsDate(Cells(2, col.Column).Value) Then
            col.NumberFormat = "mm/dd/yyyy"
        End If
    Next col
    
    ' Apply alternating row colors
    Dim i As Long
    For i = 2 To UsedRange.Rows.Count
        If i Mod 2 = 0 Then
            Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
        End If
    Next i
    
    MsgBox "Worksheet formatting completed!", vbInformation
End Sub