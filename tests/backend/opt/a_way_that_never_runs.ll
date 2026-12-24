; What a way that never runs did with a variable does not keep it in memory, cases that give the same number are one, and a division
; that leaves nothing is a product.
; gone: alloca
; gone: sdiv
; count 1: mul i64 .* 14757395258967641293
; count 1: mul i32 .* 3067833783
; count 1: phi i32 .*%b1.*%b2.*%b3
target triple = "x86_64-pc-windows-msvc"
@numbers = global [2 x i32] [i32 5, i32 9]
@sink = global ptr null
define internal i32 @perhaps(ptr %p, i1 %keep) {
  br i1 %keep, label %yes, label %no
yes:
  store volatile ptr %p, ptr @sink
  br label %no
no:
  %v = load i32, ptr %p
  %w = add i32 %v, 1
  store i32 %w, ptr %p
  ret i32 %w
}
define i32 @kept(i32 %x) noinline {
  %s = alloca i32
  store i32 %x, ptr %s
  %a = call i32 @perhaps(ptr %s, i1 false)
  %b = load i32, ptr %s
  %c = mul i32 %a, %b
  ret i32 %c
}
define i64 @apart(ptr %x, ptr %y) noinline {
  %a = ptrtoint ptr %x to i64
  %b = ptrtoint ptr %y to i64
  %d = sub i64 %a, %b
  %n = sdiv exact i64 %d, 20
  ret i64 %n
}
define i32 @sevenths(i32 %x) noinline {
  %n = sdiv exact i32 %x, 7
  ret i32 %n
}
define i32 @grade(i32 %x) noinline {
  switch i32 %x, label %other [ i32 1, label %a i32 5, label %b i32 9, label %c i32 40, label %d ]
a:
  br label %join
b:
  br label %join
c:
  br label %join
d:
  br label %join
other:
  br label %join
join:
  %r = phi i32 [ 3, %a ], [ 8, %b ], [ 3, %c ], [ 8, %d ], [ 0, %other ]
  ret i32 %r
}
define i32 @main() {
  %five = load volatile i32, ptr @numbers
  %q = getelementptr i8, ptr @numbers, i64 4
  %nine = load volatile i32, ptr %q
  %k = call i32 @kept(i32 %five)
  %x = getelementptr i8, ptr @numbers, i64 60
  %f = call i64 @apart(ptr @numbers, ptr %x)
  %g = trunc i64 %f to i32
  %m = mul i32 %nine, -7
  %h = call i32 @sevenths(i32 %m)
  %i = call i32 @grade(i32 %five)
  %j = call i32 @grade(i32 %nine)
  %l = call i32 @grade(i32 6)
  %i1 = mul i32 %i, 10
  %s0 = add i32 %k, %g
  %s1 = add i32 %s0, %h
  %s2 = add i32 %s1, %i1
  %s3 = add i32 %s2, %j
  %s4 = add i32 %s3, %l
  %e = sub i32 %s4, 107
  ret i32 %e
}
