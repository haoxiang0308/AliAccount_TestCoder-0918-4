const std = @import("std");
const Point = struct {
    x: f64,
    y: f64,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерация случайного имени файла
    var seed: u64 = @truncate(@as(u128, @bitCast(std.time.microTimestamp())));
    var prng = std.Random.DefaultPrng.init(seed);
    const random = prng.random();
    
    var file_name: [16]u8 = undefined;
    const alphabet = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (&file_name) |*byte| {
        byte.* = alphabet[random.uintAtMost(usize, alphabet.len - 1)];
    }
    
    const file = try std.fs.cwd().createFile(&file_name, .{});
    defer file.close();
    
    // Запись информации о точке в файл
    try file.writeAll(try std.fmt.allocPrint(
        std.heap.page_allocator,
        "Point: x={d}, y={d}\n", 
        .{ point.x, point.y }
    ));
    
    std.debug.print("Точка сохранена в файл: {s}\n", .{file_name});
}