-- Ada package for mathematical operations
package Math_Ops is
   -- Function to add two numbers
   function Add(A, B : in Float) return Float;
   
   -- Function to subtract two numbers
   function Subtract(A, B : in Float) return Float;
   
   -- Function to multiply two numbers
   function Multiply(A, B : in Float) return Float;
   
   -- Function to divide two numbers
   function Divide(A, B : in Float) return Float;
   
   -- Function to calculate power
   function Power(Base, Exponent : in Float) return Float;
   
   -- Function to calculate square root
   function Square_Root(Value : in Float) return Float;
   
end Math_Ops;

-- Package body
package body Math_Ops is
   
   function Add(A, B : in Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : in Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : in Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : in Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : in Float) return Float is
      Result : Float := 1.0;
      I : Integer;
   begin
      if Exponent = 0.0 then
         return 1.0;
      elsif Exponent > 0.0 then
         for I in 1 .. Integer(Exponent) loop
            Result := Result * Base;
         end loop;
      else
         for I in 1 .. abs(Integer(Exponent)) loop
            Result := Result * Base;
         end loop;
         Result := 1.0 / Result;
      end if;
      return Result;
   end Power;
   
   function Square_Root(Value : in Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.0001;
      Guess : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      end if;
      
      loop
         Guess := (X + Value / X) / 2.0;
         exit when abs(Guess - X) < Tolerance;
         X := Guess;
      end loop;
      
      return X;
   end Square_Root;

end Math_Ops;