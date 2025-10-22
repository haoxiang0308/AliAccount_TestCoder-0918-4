import os
import random
import string

def generate_random_vba_file():
    # VBA macro content
    vba_code = '''Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Format headers in row 1
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Columns.AutoFit
    
    ' Format the first column as bold
    Columns(1).Font.Bold = True
    
    ' Add borders to the used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format any cells with numbers to have 2 decimal places
    Dim cell As Range
    For Each cell In ActiveSheet.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            cell.NumberFormat = "#,##0.00"
        End If
    Next cell
    
    ' Apply alternating row colors
    Dim i As Long
    Dim lastRow As Long
    Dim lastCol As Long
    
    lastRow = ActiveSheet.UsedRange.Rows.Count + ActiveSheet.UsedRange.Row - 1
    lastCol = ActiveSheet.UsedRange.Columns.Count + ActiveSheet.UsedRange.Column - 1
    
    For i = 2 To lastRow Step 2
        Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub'''

    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    filename = f"{random_name}.vba"
    
    # Write the VBA code to the randomly named file
    with open(filename, 'w') as f:
        f.write(vba_code)
    
    print(f"VBA macro saved to: {filename}")
    return filename

if __name__ == "__main__":
    generate_random_vba_file()