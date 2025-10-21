.section .text
.global add_numbers

# Function: add_numbers
# Parameters: two integers in %rdi and %rsi (first and second parameter)
# Returns: sum of the two parameters
add_numbers:
    movq    %rdi, %rax    # Move first parameter to %rax
    addq    %rsi, %rax    # Add second parameter to %rax
    ret                   # Return the result in %rax