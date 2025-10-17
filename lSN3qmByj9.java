import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

public class RandomCalculatorTest {
    
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3));
        
        // Test negative numbers
        assertEquals(-1, calculator.add(-4, 3));
        
        // Test with zero
        assertEquals(7, calculator.add(7, 0));
        assertEquals(-3, calculator.add(-3, 0));
        assertEquals(0, calculator.add(0, 0));
        
        // Test with negative numbers
        assertEquals(-8, calculator.add(-5, -3));
    }
}

class Calculator {
    public int add(int a, int b) {
        return a + b;
    }
}