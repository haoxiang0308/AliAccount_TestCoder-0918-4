const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создание экземпляра структуры точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Вывод информации о точке
    std.debug.print("Point: x = {}, y = {}\n", .{ point.x, point.y });
    
    // Сохранение информации в файл
    const file = try std.fs.cwd().createFile("point_output.txt", .{});
    defer file.close();
    
    try file.writeAll("Point coordinates:\n");
    try file.print("x: {}\n", .{point.x});
    try file.print("y: {}\n", .{point.y});
}