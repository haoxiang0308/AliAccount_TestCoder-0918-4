Attribute VB_Name = "FormatSheetMacro"
Sub FormatExcelSheet()
    ' Format an Excel sheet with common formatting options
    
    ' Set variables for the worksheet
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the data range with borders
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol))
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With
    
    ' Format alternating rows
    Dim i As Long
    For i = 2 To lastRow Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Format numbers in columns that contain numeric data
    Dim j As Long
    For j = 1 To lastCol
        If IsNumeric(ws.Cells(2, j).Value) And ws.Cells(2, j).Value <> "" Then
            ws.Columns(j).NumberFormat = "#,##0.00"
        End If
    Next j
    
    ' Add a title to the sheet
    ws.Range("A1").Select
    ws.Range("A1").Value = "FORMATTED DATA"
    
    MsgBox "Sheet formatting completed successfully!", vbInformation
End Sub