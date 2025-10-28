const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var random = prng.random();
    
    var filename: [16]u8 = undefined;
    const charset = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (&filename) |*byte| {
        byte.* = charset[random.uintLessThan(usize, charset.len)];
    }
    
    // Добавляем расширение .zig
    var full_filename = try std.fmt.allocPrint(std.heap.page_allocator, "{s}.zig", .{filename[0..]});
    defer std.heap.page_allocator.free(full_filename);
    
    // Сохраняем структуру в файл
    const file = try std.fs.cwd().createFile(full_filename, .{});
    defer file.close();
    
    try file.writeAll("const x = ");
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "{d};\n", .{point.x}));
    try file.writeAll("const y = ");
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "{d};\n", .{point.y}));
    try file.writeAll("const point = .{ .x = x, .y = y };\n");
    
    std.debug.print("Структура точки сохранена в файл: {s}\n", .{full_filename});
}