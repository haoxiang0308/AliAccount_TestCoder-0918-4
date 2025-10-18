const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const allocator = std.heap.page_allocator;
    var point = Point{ .x = 3.5, .y = 7.2 };
    
    // Generate a random filename
    var seed: u64 = @bitCast(std.time.milliTimestamp());
    var prng = std.rand.DefaultPrng.init(seed);
    var random = prng.random();
    
    var filename_buffer: [16]u8 = undefined;
    const charset = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (filename_buffer) |*byte| {
        byte.* = charset[random.intRangeAtMost(usize, 0, charset.len - 1)];
    }
    var filename = try std.fmt.allocPrint(allocator, "{s}.dat", .{filename_buffer[0..]});
    
    // Write the point to the file
    var file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Point saved to file: {s}\n", .{filename});
}