// Zig error handling using union enums
const std = @import("std");

// Define an enum for possible errors
const MyError = error{
    FileNotFound,
    PermissionDenied,
    OutOfMemory,
    InvalidInput,
};

// Define a union type that can hold either a value or an error
const Result = union(enum) {
    value: i32,
    error: MyError,
};

// Alternative: Using Zig's built-in error union type (T!U)
const IntResult = i32 || MyError;

// Function that returns a union enum result
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .error = MyError.InvalidInput };
    }
    return Result{ .value = a / b };
}

// Function that returns Zig's built-in error union
fn safeDivide(a: i32, b: i32) IntResult {
    if (b == 0) {
        return MyError.InvalidInput;
    }
    return a / b;
}

// Function that processes user data and might fail
fn processUserData(input: []const u8) Result {
    if (input.len == 0) {
        return Result{ .error = MyError.InvalidInput };
    }
    
    // Simulate processing that might fail
    if (input.len > 100) {
        return Result{ .error = MyError.OutOfMemory };
    }
    
    // Process and return result
    var sum: i32 = 0;
    for (input) |char| {
        sum += @intCast(char);
    }
    return Result{ .value = sum };
}

pub fn main() void {
    // Example 1: Using custom union enum
    const result1 = divide(10, 2);
    switch (result1) {
        .value => |val| std.debug.print("Division result: {}\n", .{val}),
        .error => |err| std.debug.print("Error occurred: {}\n", .{err}),
    }
    
    const result2 = divide(10, 0);
    switch (result2) {
        .value => |val| std.debug.print("Division result: {}\n", .{val}),
        .error => |err| std.debug.print("Error occurred: {}\n", .{err}),
    }
    
    // Example 2: Using Zig's built-in error union
    const result3 = safeDivide(15, 3) catch |err| {
        std.debug.print("Safe division error: {}\n", .{err});
        return;
    };
    std.debug.print("Safe division result: {}\n", .{result3});
    
    // Example 3: Handling user data processing
    const userDataResult = processUserData("Hello, Zig!");
    switch (userDataResult) {
        .value => |val| std.debug.print("Processed user data result: {}\n", .{val}),
        .error => |err| std.debug.print("User data processing error: {}\n", .{err}),
    }
    
    // Example 4: Error propagation with try and catch
    var result4: IntResult = MyError.FileNotFound;
    const value = result4 catch |err| {
        std.debug.print("Caught error during processing: {}\n", .{err});
        0  // default value
    };
    std.debug.print("Value after error handling: {}\n", .{value});
}

