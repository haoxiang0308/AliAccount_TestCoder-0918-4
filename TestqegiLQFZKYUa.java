import org.junit.Test;
import org.junit.jupiter.api.Assertions;
import static org.junit.jupiter.api.Assertions.assertEquals;

public class TestqegiLQFZKYUa {
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        int result = calculator.add(2, 3);
        assertEquals(5, result, "2 + 3 should equal 5");
        
        // Additional test cases
        assertEquals(0, calculator.add(0, 0), "0 + 0 should equal 0");
        assertEquals(-1, calculator.add(-5, 4), "-5 + 4 should equal -1");
        assertEquals(100, calculator.add(50, 50), "50 + 50 should equal 100");
    }
}
