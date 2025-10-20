const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Определяем структуру точки
const Point = struct {
    x: f64,
    y: f64,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    var point = Point{ .x = 10.5, .y = 20.3 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var random_name = try std.fmt.allocPrint(allocator, "point_data_{}.txt", .{std.time.milliTimestamp()});
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll("Point Data:\n");
    try file.writeAll(try std.fmt.allocPrint(allocator, "x: {}\n", .{point.x}));
    try file.writeAll(try std.fmt.allocPrint(allocator, "y: {}\n", .{point.y}));
    
    print("Point data saved to file: {s}\n", .{random_name});
}