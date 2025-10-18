const std = @import("std");
const print = std.debug.print;
const fmt = std.fmt;
const fs = std.fs;
const ArrayList = std.ArrayList;
const random = @import("std").random;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр структуры точки
    var point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var random = prng.random();
    
    var filename_buffer: [32]u8 = undefined;
    const filename = try fmt.bufPrint(&filename_buffer, "point_data_{}.dat", .{random.int(u32)});
    
    // Сохраняем точку в файл
    const file = try fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(fmt.bufPrintAlloc(std.heap.page_allocator, "{d},{d}", .{ point.x, point.y }) catch {
        std.debug.print("Error allocating memory for point data\n", .{});
        return;
    });
    
    print("Point data saved to file: {s}\n", .{filename});
}