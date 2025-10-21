import random
import string
import os
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"macro_{random_string}_{timestamp}.vba"
    return filename

def create_vba_macro_content():
    """Return the VBA macro content for formatting an Excel sheet"""
    vba_content = """' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format alternate rows
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Add borders
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format date columns (if any)
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsDate(cell.Value) Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub"""
    return vba_content

def main():
    # Generate a random .vba filename
    random_filename = generate_random_vba_filename()
    full_path = os.path.join("/workspace", random_filename)
    
    # Create the VBA macro content
    vba_content = create_vba_macro_content()
    
    # Write the content to the randomly named file
    with open(full_path, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {full_path}")
    return full_path

if __name__ == "__main__":
    main()