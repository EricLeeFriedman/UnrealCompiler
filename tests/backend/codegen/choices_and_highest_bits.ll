; A choice starts with the one of the two whose register nothing else needs, so there is no move to make; the number of the
; highest bit is what `bsr` gives; and a constant that is shifted is made where the result goes.
; bytes 0: 83f03f
; bytes 0: 83f13f
; bytes 1: 4885c0480f44c1
; bytes 1: 480fbdc9b801000000d3e0
target triple = "x86_64-pc-windows-msvc"
@sink = global i64 0
declare i64 @llvm.ctlz.i64(i64, i1)
define i64 @first_of(ptr %list) noinline {
  %p = getelementptr i8, ptr %list, i64 8
  %far = load ptr, ptr %p
  %none = icmp eq ptr %far, null
  %from = select i1 %none, ptr %list, ptr %far
  %v = load i64, ptr %from
  %w = load i64, ptr %list
  %r = add i64 %v, %w
  ret i64 %r
}
define i64 @least(i64 %a, i64 %b) noinline {
  %less = icmp slt i64 %a, %b
  %r = select i1 %less, i64 %a, i64 %b
  store i64 %a, ptr @sink
  ret i64 %r
}
define i32 @buckets(i64 %n) noinline {
  %zeroes = call i64 @llvm.ctlz.i64(i64 %n, i1 true)
  %log = xor i64 %zeroes, 63
  %by = trunc i64 %log to i32
  %r = shl i32 1, %by
  ret i32 %r
}
define i32 @main() {
  %a = alloca [2 x i64]
  %b = alloca i64
  store i64 5, ptr %a
  %p = getelementptr i8, ptr %a, i64 8
  store ptr null, ptr %p
  store i64 30, ptr %b
  %x = call i64 @first_of(ptr %a)
  store ptr %b, ptr %p
  %y = call i64 @first_of(ptr %a)
  %l = call i64 @least(i64 3, i64 -4)
  %m = call i64 @least(i64 -3, i64 4)
  %n = call i32 @buckets(i64 70)
  %x1 = sub i64 %x, 10
  %y1 = sub i64 %y, 35
  %l1 = add i64 %l, 4
  %m1 = add i64 %m, 3
  %n1 = sub i32 %n, 64
  %r1 = or i64 %x1, %y1
  %r2 = or i64 %l1, %m1
  %r3 = or i64 %r1, %r2
  %r4 = trunc i64 %r3 to i32
  %r = or i32 %r4, %n1
  ret i32 %r
}
