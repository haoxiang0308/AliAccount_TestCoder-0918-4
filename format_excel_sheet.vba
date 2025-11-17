' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit column widths
    ws.Columns.AutoFit
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format alternating rows
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Format date columns (if any) - assuming common date formats
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsDate(cell.Value) Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Format the sheet title area if first cell is empty or contains title
    If ws.Cells(1, 1).Value = "" Or ws.Cells(2, 1).Value = "" Then
        ws.Cells(1, 1).Value = "Formatted Data Table"
        ws.Cells(1, 1).Font.Size = 14
        ws.Cells(1, 1).Font.Bold = True
    End If
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation
End Sub

' Optional: A subroutine to run the formatting automatically when the sheet is activated
Private Sub Worksheet_Activate()
    ' Uncomment the next line if you want formatting to apply when sheet is activated
    ' Call FormatExcelSheet
End Sub