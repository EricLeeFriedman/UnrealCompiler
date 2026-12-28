; What a function asks of its arguments before it returns at once is asked before it saves a register (cg_early.cpp): a pointer, a
; byte, one flag and then another in memory, a count in memory against an argument, bits. What is loaded for more than that is read
; once, and nothing that writes memory is passed over.
; optimized bytes 1: 4885c9742a53
; optimized bytes 1: 80fac8721e53
; optimized bytes 1: f6c201752cf60101742d56
; optimized bytes 1: 483951087e2c53
; optimized bytes 1: 534883ec208b1985db
target triple = "x86_64-pc-windows-msvc"
@five = global i32 5
@zero = global i32 0
@out = global i32 0
@array = global [2 x i64] [i64 0, i64 6]
define i32 @work(i32 %x) noinline {
  %r = add i32 %x, 1
  ret i32 %r
}
define i32 @nothing(ptr %p, i32 %x) noinline {
entry:
  %none = icmp eq ptr %p, null
  br i1 %none, label %out, label %go
go:
  %a = call i32 @work(i32 %x)
  %b = load i32, ptr %p
  %c = call i32 @work(i32 %b)
  %d = add i32 %a, %c
  br label %out
out:
  %r = phi i32 [ 7, %entry ], [ %d, %go ]
  ret i32 %r
}
define i32 @small(i32 %x, i8 %n) noinline {
  %few = icmp ult i8 %n, 200
  br i1 %few, label %out, label %go
go:
  %a = call i32 @work(i32 %x)
  %b = call i32 @work(i32 %a)
  %c = add i32 %b, %x
  ret i32 %c
out:
  ret i32 %x
}
define signext i16 @flag(ptr %p, i1 %skip, i32 %x) noinline {
  %y = shl i32 %x, 1
  br i1 %skip, label %out, label %ask
ask:
  %f = load i8, ptr %p
  %set = trunc i8 %f to i1
  br i1 %set, label %go, label %out2
go:
  %a = call i32 @work(i32 %y)
  %b = call i32 @work(i32 %x)
  %c = add i32 %a, %b
  %d = trunc i32 %c to i16
  ret i16 %d
out:
  ret i16 -3
out2:
  ret i16 0
}
define i64 @count(ptr %array, i64 %most, i64 %x) noinline {
  %at = getelementptr inbounds i8, ptr %array, i64 8
  %n = load i64, ptr %at
  %many = icmp sgt i64 %n, %most
  br i1 %many, label %go, label %out
go:
  %y = trunc i64 %x to i32
  %a = call i32 @work(i32 %y)
  %b = call i32 @work(i32 %a)
  %c = zext i32 %b to i64
  %d = add i64 %c, %x
  %e = add i64 %d, %most
  ret i64 %e
out:
  ret i64 %x
}
define i32 @read_once(ptr %p) noinline {
  %n = load i32, ptr %p
  %none = icmp eq i32 %n, 0
  br i1 %none, label %out, label %go
go:
  %a = call i32 @work(i32 %n)
  %b = call i32 @work(i32 %a)
  %c = add i32 %b, %n
  ret i32 %c
out:
  ret i32 0
}
define double @bits(double %x, i32 %flags, ptr %to) noinline {
  %one = and i32 %flags, 4097
  %none = icmp eq i32 %one, 0
  br i1 %none, label %out, label %go
go:
  %a = call i32 @work(i32 %flags)
  store i32 %a, ptr %to
  %b = call i32 @work(i32 %a)
  %c = fadd double %x, 1.0
  ret double %c
out:
  ret double 0.0
}
define i32 @widened(i32 %x, i32 %y) noinline {
  %wide = zext i32 %x to i64
  %few = icmp ult i64 %wide, 5
  br i1 %few, label %out, label %go
go:
  %a = call i32 @work(i32 %y)
  %b = call i32 @work(i32 %x)
  %c = add i32 %a, %b
  ret i32 %c
out:
  ret i32 -1
}
define i32 @stores_first(i32 %x) noinline {
  store i32 %x, ptr @out
  %none = icmp eq i32 %x, 0
  br i1 %none, label %out, label %go
go:
  %a = call i32 @work(i32 %x)
  %b = call i32 @work(i32 %a)
  %c = add i32 %b, %x
  ret i32 %c
out:
  ret i32 0
}
define i32 @main() {
  %v0 = call i32 @nothing(ptr null, i32 5)
  %w0 = icmp ne i32 %v0, 7
  %x0 = select i1 %w0, i32 1, i32 0
  %v1 = call i32 @nothing(ptr @five, i32 1)
  %w1 = icmp ne i32 %v1, 8
  %x1 = select i1 %w1, i32 2, i32 %x0
  %v2 = call i32 @small(i32 9, i8 199)
  %w2 = icmp ne i32 %v2, 9
  %x2 = select i1 %w2, i32 3, i32 %x1
  %v3 = call i32 @small(i32 9, i8 200)
  %w3 = icmp ne i32 %v3, 20
  %x3 = select i1 %w3, i32 4, i32 %x2
  %v4 = call signext i16 @flag(ptr null, i1 true, i32 4)
  %w4 = icmp ne i16 %v4, -3
  %x4 = select i1 %w4, i32 5, i32 %x3
  %v5 = call signext i16 @flag(ptr @zero, i1 false, i32 4)
  %w5 = icmp ne i16 %v5, 0
  %x5 = select i1 %w5, i32 6, i32 %x4
  %v6 = call signext i16 @flag(ptr @five, i1 false, i32 4)
  %w6 = icmp ne i16 %v6, 14
  %x6 = select i1 %w6, i32 7, i32 %x5
  %v7 = call i64 @count(ptr @array, i64 6, i64 70)
  %w7 = icmp ne i64 %v7, 70
  %x7 = select i1 %w7, i32 8, i32 %x6
  %v8 = call i64 @count(ptr @array, i64 5, i64 70)
  %w8 = icmp ne i64 %v8, 147
  %x8 = select i1 %w8, i32 9, i32 %x7
  %v9 = call i32 @read_once(ptr @zero)
  %w9 = icmp ne i32 %v9, 0
  %x9 = select i1 %w9, i32 10, i32 %x8
  %v10 = call i32 @read_once(ptr @five)
  %w10 = icmp ne i32 %v10, 12
  %x10 = select i1 %w10, i32 11, i32 %x9
  %v11 = call double @bits(double 3.0, i32 4094, ptr @out)
  %w11 = fcmp une double %v11, 0.0
  %x11 = select i1 %w11, i32 12, i32 %x10
  %v12 = call double @bits(double 3.0, i32 4096, ptr @out)
  %w12 = fcmp une double %v12, 4.0
  %x12 = select i1 %w12, i32 13, i32 %x11
  %v13 = call i32 @widened(i32 4, i32 1)
  %w13 = icmp ne i32 %v13, -1
  %x13 = select i1 %w13, i32 14, i32 %x12
  %v14 = call i32 @widened(i32 5, i32 1)
  %w14 = icmp ne i32 %v14, 8
  %x14 = select i1 %w14, i32 15, i32 %x13
  store i32 9, ptr @out
  %s = call i32 @stores_first(i32 0)
  %o = load i32, ptr @out
  %sum = add i32 %s, %o
  %bad = icmp ne i32 %sum, 0
  %all = select i1 %bad, i32 99, i32 %x14
  ret i32 %all
}
