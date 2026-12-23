; Bit-fields beside each other are read and written as integers of 3, 5, 6 and 7 bytes, of a slot that is read whole.
; count 0: = alloca
target triple = "x86_64-pc-windows-msvc"

define i64 @set_low(i64 %x) noinline {
  %s = alloca i64
  store i64 %x, ptr %s
  %a = load i24, ptr %s
  %b = and i24 %a, -8
  %c = or i24 %b, 5
  store i24 %c, ptr %s
  %r = load i64, ptr %s
  ret i64 %r
}
define i64 @halves(i16 %x, i48 %y) noinline {
  %s = alloca i64
  store i16 %x, ptr %s
  %p = getelementptr i8, ptr %s, i64 2
  store i48 %y, ptr %p
  %r = load i64, ptr %s
  ret i64 %r
}
define i64 @across(i64 %x, i56 %y, i1 %c) noinline {
entry:
  %s = alloca [2 x i64]
  %h = getelementptr i8, ptr %s, i64 8
  store i64 %x, ptr %s
  store i64 -1, ptr %h
  br i1 %c, label %yes, label %join
yes:
  %p = getelementptr i8, ptr %s, i64 5
  store i56 %y, ptr %p
  br label %join
join:
  %q = getelementptr i8, ptr %s, i64 4
  %v = load i40, ptr %q
  %r = zext i40 %v to i64
  ret i64 %r
}
define i32 @main() {
  %a = call i64 @set_low(i64 -1)
  %b = call i64 @halves(i16 4660, i48 95075992133360)
  %c = call i64 @across(i64 1311768467463790320, i56 1108152157446, i1 true)
  %d = call i64 @across(i64 1311768467463790320, i56 1108152157446, i1 false)
  %x1 = icmp eq i64 %a, -3
  %x2 = icmp eq i64 %b, 6230900220451885620
  %x3 = icmp eq i64 %c, 12952340088
  %x4 = icmp eq i64 %d, 1095522080376
  %y1 = and i1 %x1, %x2
  %y2 = and i1 %x3, %x4
  %y3 = and i1 %y1, %y2
  %r = select i1 %y3, i32 0, i32 1
  ret i32 %r
}
