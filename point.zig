const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Генерируем случайное имя файла
    var seed: u64 = @bitCast(std.time.microTimestamp());
    var prng = std.rand.DefaultPrng.init(seed);
    var random = prng.random();
    const random_number = random.int(u32);
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    const filename = try std.fmt.allocPrint(allocator, "point_data_{}.txt", .{random_number});
    defer allocator.free(filename);
    
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    try file.writer().print("Point coordinates:\nx: {d}\ny: {d}\n", .{ point.x, point.y });
    
    std.debug.print("Point data saved to file: {s}\n", .{filename});
}