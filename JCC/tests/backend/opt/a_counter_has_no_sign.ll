; A counter that was in memory is known never to be negative once it is a phi, so nothing asks. Some bits of a number that was cut off
; and widened are taken from the number itself, and what asks for one of them looks there.
; gone: icmp sge
; gone: icmp slt i32 %v[0-9]*, 0
; gone: zext i8
target triple = "x86_64-pc-windows-msvc"
@list = global [4 x i32] [i32 3, i32 9, i32 27, i32 81]
@count = global i32 4
@bits = global i64 293
declare void @abort()
define internal ptr @at(i32 %i) alwaysinline {
  %slot = alloca i32
  store i32 %i, ptr %slot
  %a = load i32, ptr %slot
  %low = icmp sge i32 %a, 0
  %n = load i32, ptr @count
  %high = icmp slt i32 %a, %n
  %ok = and i1 %low, %high
  br i1 %ok, label %good, label %bad
bad:
  call void @abort()
  br label %good
good:
  %w = sext i32 %a to i64
  %p = getelementptr i32, ptr @list, i64 %w
  ret ptr %p
}
define i32 @total(i32 %n) noinline {
  %i = alloca i32
  %sum = alloca i32
  store i32 0, ptr %i
  store i32 0, ptr %sum
  br label %test
test:
  %a = load i32, ptr %i
  %go = icmp ne i32 %a, %n
  br i1 %go, label %body, label %out
body:
  %b = load i32, ptr %i
  %p = call ptr @at(i32 %b)
  %v = load i32, ptr %p
  %s = load i32, ptr %sum
  %t = add i32 %s, %v
  store i32 %t, ptr %sum
  %c = load i32, ptr %i
  %d = add nsw i32 %c, 1
  store i32 %d, ptr %i
  br label %test
out:
  %r = load i32, ptr %sum
  ret i32 %r
}
define i32 @some(i64 %x) noinline {
  %cut = trunc i64 %x to i8
  %m = and i8 %cut, 63
  %w = zext i8 %m to i32
  %b = and i32 %w, 32
  %c = icmp eq i32 %b, 0
  br i1 %c, label %no, label %yes
yes:
  ret i32 %w
no:
  ret i32 0
}
define i32 @main() {
  %n = load volatile i32, ptr @count
  %a = call i32 @total(i32 %n)
  %x = load volatile i64, ptr @bits
  %b = call i32 @some(i64 %x)
  %c = add i32 %a, %b
  %d = sub i32 %c, 157
  ret i32 %d
}
