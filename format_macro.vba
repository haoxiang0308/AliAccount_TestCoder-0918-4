Attribute VB_Name = "FormatSheetMacro"
Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with common formatting options
    
    ' Format headers (row 1)
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 255) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Columns.AutoFit
    
    ' Add borders to the used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format the first column as date if it contains dates
    Dim cell As Range
    For Each cell In Columns(1).Rows
        If IsDate(cell.Value) And cell.Value <> "" Then
            Columns(1).NumberFormat = "mm/dd/yyyy"
            Exit For
        End If
    Next cell
    
    ' Shade alternating rows for better readability
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ActiveSheet.UsedRange.Rows.Count + ActiveSheet.UsedRange.Row - 1
    lastCol = ActiveSheet.UsedRange.Columns.Count + ActiveSheet.UsedRange.Column - 1
    
    Dim i As Long
    For i = 2 To lastRow ' Start from row 2 to skip headers
        If i Mod 2 = 0 Then
            Range(Cells(i, 1), Cells(i, lastCol)).Interior.Color = RGB(240, 240, 240) ' Light gray
        End If
    Next i
    
    MsgBox "Excel sheet formatted successfully!", vbInformation
End Sub