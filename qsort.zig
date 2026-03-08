const std = @import("std");

pub fn main() !void{
  std.debug.print("array!\n", .{});
  const arr = [_]u32{5, 4, 7, 9, 2, 3, 6, 1, 0, 8};
  for(arr) |i| {
    std.debug.print("{any} ", .{ i });
  }
  std.debug.print("\n", .{});

  std.debug.print("sort start!\n", .{});
  const arr2 = qsort(&arr);

  std.debug.print("sort finish!\n", .{});
  for(arr2) |i| {
    std.debug.print("{any} ", .{ i });
  }
  std.debug.print("\n", .{});
}

fn qsort(arr: []const u32) []const u32 {
  return arr;
}
