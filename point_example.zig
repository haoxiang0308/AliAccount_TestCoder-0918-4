const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Определяем структуру точки
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point(x: {d}, y: {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    var point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Создаем файл со случайным именем для сохранения информации о точке
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    // Генерируем случайное имя файла
    var seed: u64 = @bitCast(std.time.microTimestamp());
    var prng = std.Random.DefaultPrng.init(seed);
    var random = prng.random();
    
    var filename = try std.ArrayList(u8).initCapacity(allocator, 20);
    defer filename.deinit();
    
    // Добавляем префикс к имени файла
    try filename.appendSlice("point_");
    
    // Генерируем случайные символы для имени файла
    const chars = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (0..12) |_| {
        const c = chars[random.uintAtMost(usize, chars.len - 1)];
        try filename.append(c);
    }
    
    try filename.appendSlice(".dat");
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(filename.items, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    print("Точка сохранена в файл: {s}\n", .{filename.items});
}