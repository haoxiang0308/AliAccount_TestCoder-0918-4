const std = @import("std");
const Point = struct {
    x: f64,
    y: f64,
};

pub fn main() !void {
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Генерируем случайное имя файла
    var seed: u64 = @intCast(std.time.microTimestamp());
    var prng = std.rand.DefaultPrng.init(seed);
    var random = prng.random();
    
    var filename: [16]u8 = undefined;
    const alphabet = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (&filename) |*char| {
        char.* = alphabet[random.intRangeAtMost(usize, 0, alphabet.len - 1)];
    }
    
    const file = try std.fs.cwd().createFile(&filename, .{});
    defer file.close();
    
    // Сохраняем точку в файл
    try file.writeAll(try std.json.stringifyAlloc(std.heap.page_allocator, point, .{}));
    
    std.debug.print("Точка сохранена в файл: {s}\n", .{filename});
}