' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    ' Format headers
    With Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 255) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns("A:Z").AutoFit
    
    ' Add borders to the data range
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = Cells(Rows.Count, 1).End(xlUp).Row
    lastCol = Cells(1, Columns.Count).End(xlToLeft).Column
    Range(Cells(1, 1), Cells(lastRow, lastCol)).Borders.LineStyle = xlContinuous
    
    ' Format alternate rows
    Dim i As Long
    For i = 2 To lastRow Step 2
        Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    ' Format numbers in specific columns if needed
    On Error Resume Next
    Columns("D:E").NumberFormat = "#,##0.00" ' Format as numbers with 2 decimals
    On Error GoTo 0
    
    MsgBox "Excel sheet formatted successfully!"
End Sub