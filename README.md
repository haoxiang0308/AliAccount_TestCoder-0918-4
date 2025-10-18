# Zig Point Structure Example

This project demonstrates creating a Zig structure to store point information and saving it to a file with a random name.

## Code Description

The `point.zig` file contains:

1. A `Point` struct with `x` and `y` coordinates (f32 types)
2. A main function that:
   - Creates an instance of the Point struct with sample values
   - Generates a random filename using the current timestamp as a seed
   - Creates a file with the random name and saves the point data in binary format
   - Prints the name of the created file

## Expected Execution

If Zig were installed, you would run:

```bash
zig run point.zig
```

This would create a file with a random name (e.g., `a1b2c3d4e5f6.dat`) containing the binary representation of the Point struct.

## Actual Files Created

Since Zig is not installed in this environment, the actual execution did not happen. However, the `point.zig` file contains the complete implementation as described above.