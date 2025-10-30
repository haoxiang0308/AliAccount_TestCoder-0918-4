import datetime
import random
import string
import sys
import os
from functools import wraps

def print_and_save_compile_info():
    """
    Simulates an Elixir macro that captures and saves compile-time information.
    In Python, this captures runtime information when the function is called.
    """
    # Get runtime information (similar to what a macro would capture at compile time in Elixir)
    frame = sys._getframe(1)  # Get calling frame
    filename = frame.f_code.co_filename
    function_name = frame.f_code.co_name
    line_number = frame.f_lineno
    
    # Generate runtime information
    runtime_info = {
        'file': filename,
        'function': function_name,
        'line': line_number,
        'runtime': datetime.datetime.now(),
        'python_version': sys.version,
        'platform': sys.platform,
        'node': os.uname().nodename if hasattr(os, 'uname') else 'N/A'
    }
    
    # Print runtime information
    print("Runtime information (simulating compile-time info):")
    for key, value in runtime_info.items():
        print(f"{key}: {value}")
    
    # Generate random filename
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    filename = f"compile_info_{random_suffix}.py"
    
    # Save runtime info to the randomly named file
    with open(filename, 'w') as f:
        f.write(f"# Runtime information generated at {runtime_info['runtime']}\n")
        f.write("# This simulates the data that would be captured at compile-time in Elixir\n")
        f.write("runtime_info = {\n")
        for key, value in runtime_info.items():
            f.write(f"    '{key}': {repr(value)},\n")
        f.write("}\n")
    
    print(f"Runtime information saved to: {filename}")
    
    return runtime_info

def macro_like_decorator(func):
    """
    A decorator that simulates macro behavior by printing and saving information
    when the decorated function is called.
    """
    @wraps(func)
    def wrapper(*args, **kwargs):
        print_and_save_compile_info()
        return func(*args, **kwargs)
    return wrapper

# Example usage
class ExampleClass:
    @macro_like_decorator
    def example_method(self):
        print("Inside example method")
        return "done"

def example_function():
    print("Inside example function")
    print_and_save_compile_info()
    return "done"

# Demonstrate the functionality
print("Using the macro-like function in main module:")
example_function()

print("\nUsing the macro-like decorator:")
example_instance = ExampleClass()
example_instance.example_method()