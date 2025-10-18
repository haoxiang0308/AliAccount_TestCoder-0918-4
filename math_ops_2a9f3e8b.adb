-- Ada package for mathematical operations
package Math_Ops is
   -- Function to add two numbers
   function Add(A, B : Float) return Float;
   
   -- Function to subtract two numbers
   function Subtract(A, B : Float) return Float;
   
   -- Function to multiply two numbers
   function Multiply(A, B : Float) return Float;
   
   -- Function to divide two numbers
   function Divide(A, B : Float) return Float;
   
   -- Function to calculate power
   function Power(Base, Exponent : Float) return Float;
   
   -- Function to calculate square root
   function Square_Root(Value : Float) return Float;
end Math_Ops;

-- Package body
package body Math_Ops is
   function Add(A, B : Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : Float) return Float is
      Result : Float := 1.0;
      Temp_Exponent : Integer := Integer(Exponent);
   begin
      -- Simple implementation for integer exponents
      if Exponent = Float(Temp_Exponent) and then Temp_Exponent >= 0 then
         for I in 1 .. Temp_Exponent loop
            Result := Result * Base;
         end loop;
      elsif Exponent = Float(Temp_Exponent) and then Temp_Exponent < 0 then
         Temp_Exponent := -Temp_Exponent;
         for I in 1 .. Temp_Exponent loop
            Result := Result * Base;
         end loop;
         Result := 1.0 / Result;
      else
         -- For non-integer exponents, we raise an exception as this is a simplified implementation
         raise Program_Error with "Non-integer exponents not supported in this implementation";
      end if;
      return Result;
   end Power;
   
   function Square_Root(Value : Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.00001;
      Temp : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      else
         loop
            Temp := X;
            X := 0.5 * (X + Value / X);  -- Newton's method
            exit when abs(X - Temp) < Tolerance;
         end loop;
         return X;
      end if;
   end Square_Root;
end Math_Ops;