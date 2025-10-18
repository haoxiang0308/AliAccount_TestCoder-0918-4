package body Math_Pkg_Gnfamhaqba is
   -- Function to add two numbers
   function Add(A, B : in Float) return Float is
   begin
      return A + B;
   end Add;
   
   -- Function to subtract two numbers
   function Subtract(A, B : in Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   -- Function to multiply two numbers
   function Multiply(A, B : in Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   -- Function to divide two numbers
   function Divide(A, B : in Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   -- Function to calculate power
   function Power(Base, Exponent : in Float) return Float is
      Result : Float := 1.0;
      I : Integer := Integer(Exponent);
   begin
      if Exponent = 0.0 then
         return 1.0;
      elsif Exponent = Float(I) and Exponent > 0.0 then
         -- Integer positive exponent
         for J in 1..I loop
            Result := Result * Base;
         end loop;
         return Result;
      else
         -- For negative or fractional exponents, use logarithms (simplified approach)
         -- In a real implementation, you might want to use a more robust algorithm
         raise Program_Error with "Power function for fractional/negative exponents not fully implemented";
      end if;
   end Power;
   
   -- Function to calculate square root using Newton's method
   function Square_Root(Value : in Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.000001;
      Temp : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      else
         loop
            Temp := X;
            X := 0.5 * (X + Value / X);  -- Newton's method formula
            exit when abs(X - Temp) < Tolerance;
         end loop;
         return X;
      end if;
   end Square_Root;
   
   -- Function to find maximum of two numbers
   function Max(A, B : in Float) return Float is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   -- Function to find minimum of two numbers
   function Min(A, B : in Float) return Float is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;

end Math_Pkg_Gnfamhaqba;