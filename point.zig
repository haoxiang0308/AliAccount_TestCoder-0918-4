const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    const random = prng.random();
    
    // Generate random filename
    const random_filename = try std.fmt.allocPrint(std.heap.page_allocator, "point_data_{d}.bin", .{random.int(u32)});
    
    // Write point data to file
    const file = try std.fs.cwd().createFile(random_filename, .{});
    defer file.close();
    
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Point data saved to {s}\n", .{random_filename});
}