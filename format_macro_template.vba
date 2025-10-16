' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)  ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format alternate rows
    Dim i As Long
    Dim lastRow As Long
    Dim lastCol As Long
    
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Apply alternating row colors
    For i = 2 To lastRow Step 2
        ws.Range(ws.Cells(i, 1), ws.Cells(i, lastCol)).Interior.Color = RGB(217, 225, 242)
    Next i
    
    ' Add borders
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol)).Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format numbers in columns that contain numbers
    Dim rng As Range
    Dim cell As Range
    
    For i = 1 To lastCol
        Set rng = ws.Columns(i).Resize(lastRow - 1).Offset(1, 0) ' Exclude header row
        For Each cell In rng
            If IsNumeric(cell.Value) And cell.Value <> "" Then
                ' Check if it looks like a date
                If IsDate(cell.Value) Then
                    cell.NumberFormat = "mm/dd/yyyy"
                ' Check if it's currency-like (contains dollar sign or is large number)
                ElseIf InStr(LCase(cell.Value), "$") > 0 Or cell.Value > 1000 Then
                    cell.NumberFormat = "$#,##0.00"
                Else
                    ' General number formatting
                    If InStr(cell.Value, ".") > 0 Then
                        cell.NumberFormat = "#,##0.00"
                    Else
                        cell.NumberFormat = "#,##0"
                    End If
                End If
            End If
        Next cell
    Next i
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub

' Optional: A subroutine to run the formatting automatically when the sheet is opened
Sub Auto_Open()
    ' Call the format function when the macro is run
    FormatExcelSheet
End Sub