const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Определяем структуру точки
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var random_name: [16]u8 = undefined;
    for (&random_name) |*byte| {
        byte.* = @truncate(u8, std.crypto.random.intRangeAtMost(u32, 0, 25) + 'a');
    }
    
    // Добавляем расширение .txt
    var file_name: [20]u8 = undefined;
    @memcpy(file_name[0..16], &random_name);
    @memcpy(file_name[16..20], ".txt");
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(&file_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writer().print("Point coordinates:\nx: {d}\ny: {d}\n", .{ point.x, point.y });
    
    print("Point data saved to file: {s}\n", .{&file_name});
}