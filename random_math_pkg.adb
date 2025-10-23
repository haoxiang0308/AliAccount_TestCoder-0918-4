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
      Abs_Exponent : Integer := Integer(abs Exponent);
   begin
      for I in 1 .. Abs_Exponent loop
         Result := Result * Base;
      end loop;
      
      if Exponent < 0.0 then
         return 1.0 / Result;
      else
         return Result;
      end if;
   end Power;
   
   function Sqrt(Value : Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.00001;
      Temp : Float;
   begin
      if Value <= 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      loop
         Temp := X;
         X := 0.5 * (X + Value / X);  -- Newton's method
         exit when abs(X - Temp) < Tolerance;
      end loop;
      
      return X;
   end Sqrt;
   
   function Abs_Value(Value : Float) return Float is
   begin
      if Value < 0.0 then
         return -Value;
      else
         return Value;
      end if;
   end Abs_Value;

end Math_Ops;