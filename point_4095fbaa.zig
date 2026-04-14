// Структура для хранения информации о точке в 2D пространстве
const std = @import("std");

const Point = struct {
    x: f64,
    y: f64,

    // Конструктор для создания новой точки
    pub fn init(x: f64, y: f64) Point {
        return Point{
            .x = x,
            .y = y,
        };
    }

    // Метод для вычисления расстояния до другой точки
    pub fn distanceTo(self: Point, other: Point) f64 {
        const dx = self.x - other.x;
        const dy = self.y - other.y;
        return @sqrt(dx * dx + dy * dy);
    }
};

// Пример использования структуры
pub fn main() void {
    // Создание двух точек
    const p1 = Point.init(3.0, 4.0);
    const p2 = Point.init(0.0, 0.0);

    // Вычисление расстояния между точками
    const distance = p1.distanceTo(p2);

    // Вывод результатов
    std.debug.print("Point 1: ({d}, {d})\n", .{p1.x, p1.y});
    std.debug.print("Point 2: ({d}, {d})\n", .{p2.x, p2.y});
    std.debug.print("Distance: {d}\n", .{distance});
}
