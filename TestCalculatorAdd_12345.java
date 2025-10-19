import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class TestCalculatorAdd_12345 {
    
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3));
        
        // Test negative numbers
        assertEquals(-1, calculator.add(-2, 1));
        
        // Test zero
        assertEquals(10, calculator.add(10, 0));
        assertEquals(0, calculator.add(0, 0));
        
        // Test negative + negative
        assertEquals(-8, calculator.add(-3, -5));
    }
}