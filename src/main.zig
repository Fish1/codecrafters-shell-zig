const std = @import("std");

const Builtin = enum {
    unknown,
    exit,
};

pub fn main(init: std.process.Init) !void {
    var stdout = std.Io.File.stdout().writer(init.io, &.{});

    var stdin_buffer: [4096]u8 = undefined;
    var stdin = std.Io.File.stdin().readerStreaming(init.io, &stdin_buffer);

    // Suppress unused local constant error. Feel free to remove the line below.
    try stdout.interface.print("", .{});

    var run = true;
    while (run) {
        try stdout.interface.print("$ ", .{});
        const command = try stdin.interface.takeDelimiter('\n') orelse unreachable;

        const builtin = std.meta.stringToEnum(Builtin, command) orelse Builtin.unknown;
        switch (builtin) {
            .exit => {
                run = false;
            },
            else => {
                try stdout.interface.print("{s}: command not found\n", .{command});
            },
        }
    }
}
