Sub FormatSheet()
    '
    ' FormatSheet Macro
    ' Formats the active sheet with a title, bold headers, and borders.
    '

    ' Add a title in cell A1 and merge cells A1 to D1
    Range("A1:D1").Merge
    Range("A1").Value = "Monthly Report"
    Range("A1").Font.Bold = True
    Range("A1").Font.Size = 14
    Range("A1").HorizontalAlignment = xlCenter

    ' Assume headers are in row 2
    ' Make headers in row 2 bold
    Range("A2:D2").Font.Bold = True

    ' Add borders to the table from A2 to D5
    With Range("A2:D5").Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With

    ' Auto-fit column widths
    Columns("A:D").AutoFit

End Sub