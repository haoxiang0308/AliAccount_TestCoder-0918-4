// Union enum for error handling in Zig
const Result = union(enum) {
    value: i32,
    error: Error,

    const Error = enum {
        DivisionByZero,
        Overflow,
        InvalidInput,
    };
};

// Function that may return an error
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .error = Result.Error.DivisionByZero };
    }
    
    // Check for potential overflow
    if (a == std.math.minInt(i32) and b == -1) {
        return Result{ .error = Result.Error.Overflow };
    }
    
    if (a % b != 0) {
        return Result{ .error = Result.Error.InvalidInput };
    }
    
    return Result{ .value = a / b };
}

const std = @import("std");

pub fn main() void {
    // Test successful division
    const result1 = divide(10, 2);
    switch (result1) {
        .value => |val| std.debug.print("Result: {d}\n", .{val}),
        .error => |err| std.debug.print("Error occurred: {s}\n", .{@tagName(err)}),
    }
    
    // Test division by zero
    const result2 = divide(10, 0);
    switch (result2) {
        .value => |val| std.debug.print("Result: {d}\n", .{val}),
        .error => |err| std.debug.print("Error occurred: {s}\n", .{@tagName(err)}),
    }
    
    // Test invalid input (not evenly divisible)
    const result3 = divide(7, 2);
    switch (result3) {
        .value => |val| std.debug.print("Result: {d}\n", .{val}),
        .error => |err| std.debug.print("Error occurred: {s}\n", .{@tagName(err)}),
    }
    
    // Another example with a function that returns a union enum
    const safe_sqrt = getSquareRoot(16);
    switch (safe_sqrt) {
        .success => |val| std.debug.print("Square root: {d}\n", .{val}),
        .error => |err| std.debug.print("Error in square root: {s}\n", .{@tagName(err)}),
    };
    
    const negative_sqrt = getSquareRoot(-5);
    switch (negative_sqrt) {
        .success => |val| std.debug.print("Square root: {d}\n", .{val}),
        .error => |err| std.debug.print("Error in square root: {s}\n", .{@tagName(err)}),
    };
}

const SqrtResult = union(enum) {
    success: f32,
    error: SqrtError,
    
    const SqrtError = enum {
        NegativeInput,
    };
};

fn getSquareRoot(x: f32) SqrtResult {
    if (x < 0) {
        return SqrtResult{ .error = SqrtResult.SqrtError.NegativeInput };
    }
    
    return SqrtResult{ .success = @sqrt(x) };
}