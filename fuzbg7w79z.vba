Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Set the worksheet to work with (using the active sheet)
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (first row)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)  ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column (if it exists)
    If ws.UsedRange.Columns.Count >= 1 Then
        ws.Columns(1).HorizontalAlignment = xlLeft
    End If
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1  ' Black
    End With
    
    ' Format numbers in the sheet to have thousand separators
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            cell.NumberFormat = "#,##0.00"
        End If
    Next cell
    
    ' Adjust row heights
    ws.Rows.RowHeight = 15
    
    MsgBox "Worksheet formatting completed successfully!", vbInformation
End Sub