import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class TestCalculatorAdd_98765 {
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3), "2 + 3 should equal 5");
        
        // Test negative numbers
        assertEquals(-1, calculator.add(-4, 3), "-4 + 3 should equal -1");
        
        // Test zero
        assertEquals(7, calculator.add(7, 0), "7 + 0 should equal 7");
        assertEquals(0, calculator.add(0, 0), "0 + 0 should equal 0");
        
        // Test negative result
        assertEquals(-7, calculator.add(-5, -2), "-5 + (-2) should equal -7");
    }
}