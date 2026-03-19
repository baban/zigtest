const std = @import("std");
const mem = std.mem;

pub fn main() !void{
  std.debug.print("array!\n", .{});
  var arr = [_]u32{5, 4, 7, 9, 2, 3, 6, 1, 0, 8};
  for(arr) |i| {
    std.debug.print("{any} ", .{ i });
  }
  std.debug.print("\n", .{});

  std.debug.print("sort start!\n", .{});
  // std.debug.print("{any}", .{ arr.len });
  qsort(&arr, 0, arr.len - 1, 0);

  std.debug.print("sort finish!\n", .{});
  for(arr) |i| {
    std.debug.print("{any} ", .{ i });
  }
  std.debug.print("\n", .{});
}

fn partition(arr: [] u32, left: u32, right: u32) u32 {
  std.debug.print("left: {any}, right: {any} \n", .{ left, right });

  var i: u32 = left;
  var j: u32 = right;
  var pivotPt: u32 = left;
  const pivotNum: u32 = arr[pivotPt];
  
  std.debug.print("pivotNum {any} \n", .{ pivotNum });

  while( i < j ){
    while(pivotNum < arr[i]){ i += 1; }
    while(pivotNum > arr[j]){ j -= 1; }

    std.debug.print("i: {any}, j: {any}, pivotNum: {any} \n", .{ i, j, pivotNum });
    mem.swap(u32, &arr[i], &arr[j]);
    for(arr) |v| {
      std.debug.print("{any} ", .{ v });
    }
  }
  pivotPt = i;

  return pivotPt;
}

fn qsort(arr: [] u32, left: u32, right: u32, depth: u32) void {
  if(left >= right){
    return;
  }
  if(depth > 100){
    return;
  }

  const pivot = partition(arr, left, right);

  qsort(arr, left, pivot - 1, depth + 1);
  qsort(arr, pivot + 1, right, depth + 1);
}
