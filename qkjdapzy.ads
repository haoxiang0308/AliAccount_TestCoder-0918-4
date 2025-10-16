package Qkjdapzy is
   -- Function to add two integers
   function Add(A, B : Integer) return Integer;
   
   -- Function to subtract two integers
   function Subtract(A, B : Integer) return Integer;
   
   -- Function to multiply two integers
   function Multiply(A, B : Integer) return Integer;
   
   -- Function to divide two integers (with division by zero check)
   function Divide(A, B : Integer) return Float;
   
   -- Function to calculate the power of a number
   function Power(Base : Integer; Exponent : Natural) return Integer;
   
   -- Function to calculate the absolute value
   function Absolute_Value(A : Integer) return Integer;
   
   -- Function to find the maximum of two numbers
   function Maximum(A, B : Integer) return Integer;
   
   -- Function to find the minimum of two numbers
   function Minimum(A, B : Integer) return Integer;
   
   -- Function to calculate factorial
   function Factorial(N : Natural) return Natural;
   
   -- Function to check if a number is prime
   function Is_Prime(N : Positive) return Boolean;
   
end Qkjdapzy;