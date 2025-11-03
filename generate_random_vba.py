import random
import string
import os

def generate_random_vba_file():
    # Generate a random name for the VBA file
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    vba_filename = f"{random_name}.vba"
    
    # VBA code content
    vba_code = '''Sub FillCellsUsingLoops()
    Dim i As Integer
    Dim j As Integer
    Dim rowCount As Integer
    Dim colCount As Integer
    
    ' Set the number of rows and columns to fill
    rowCount = 10
    colCount = 5
    
    ' Loop through rows
    For i = 1 To rowCount
        ' Loop through columns
        For j = 1 To colCount
            ' Fill the cell with a value based on its position
            Cells(i, j).Value = "Row " & i & ", Col " & j
        Next j
    Next i
    
    ' Optional: Add some formatting
    With Range(Cells(1, 1), Cells(rowCount, colCount))
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200)
    End With
    
    MsgBox "Cells filled successfully using loops!"
End Sub

' Alternative example with different types of loops
Sub FillCellsWithDifferentLoops()
    Dim counter As Integer
    
    ' Example with Do While loop
    counter = 1
    Do While counter <= 5
        Cells(counter, 6).Value = "Do While " & counter
        counter = counter + 1
    Loop
    
    ' Example with For Each loop
    Dim cell As Range
    For Each cell In Range("A1:A5")
        cell.Offset(0, 7).Value = "For Each: " & cell.Address
    Next cell
    
    ' Example with For...Next with Step
    Dim k As Integer
    For k = 1 To 10 Step 2
        Cells(k, 8).Value = "Step Loop " & k
    Next k
End Sub'''

    # Write the VBA code to the randomly named file
    with open(vba_filename, 'w') as file:
        file.write(vba_code)
    
    print(f"VBA code saved to: {vba_filename}")
    return vba_filename

# Generate the random VBA file
random_vba_file = generate_random_vba_file()