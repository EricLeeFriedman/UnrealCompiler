; "inside" is set to 0 where a loop is left early, and asked after it: on the way that goes on it is what it was, 1, and where the
; loop is left it is 0. So nothing of it is left but the ways, also when the loop is written out, and the last test is the comparison.
; gone: select
; gone: phi i32 \[ 1,
; count 3: fcmp
target triple = "x86_64-pc-windows-msvc"
@planes = internal global [3 x float] [float 1.0, float 2.0, float 4.0], align 4

define i32 @inside(float %x, float %r) noinline {
  %in = alloca i32, align 4
  %p = alloca i32, align 4
  store i32 1, ptr %in
  store i32 0, ptr %p
  br label %head
head:
  %i = load i32, ptr %p
  %go = icmp ult i32 %i, 3
  br i1 %go, label %body, label %end
body:
  %at = zext i32 %i to i64
  %a = getelementptr float, ptr @planes, i64 %at
  %f = load float, ptr %a
  %d = fmul float %f, %x
  %out = fcmp olt float %d, %r
  br i1 %out, label %leave, label %next
leave:
  store i32 0, ptr %in
  br label %end
next:
  %j = add i32 %i, 1
  store i32 %j, ptr %p
  br label %head
end:
  %is = load i32, ptr %in
  %yes = icmp ne i32 %is, 0
  br i1 %yes, label %one, label %two
one:
  ret i32 10
two:
  ret i32 20
}

; A choice of two numbers, compared: the condition, its opposite, or neither.
define i32 @chosen(i32 %a, i32 %b) noinline {
  %c = icmp slt i32 %a, %b
  %s = select i1 %c, i32 7, i32 -3
  %x = icmp sgt i32 %s, 0
  %y = icmp eq i32 %s, -3
  %z = icmp ult i32 %s, 7
  %w = icmp ne i32 %s, 1
  %x0 = zext i1 %x to i32
  %y0 = zext i1 %y to i32
  %z0 = zext i1 %z to i32
  %w0 = zext i1 %w to i32
  %y1 = shl i32 %y0, 1
  %z1 = shl i32 %z0, 2
  %w1 = shl i32 %w0, 3
  %r0 = or i32 %x0, %y1
  %r1 = or i32 %z1, %w1
  %r = or i32 %r0, %r1
  ret i32 %r
}

define i32 @main() {
  %a = call i32 @inside(float 1.0, float 0.5)
  %b = call i32 @inside(float 1.0, float 1.5)
  %c = call i32 @inside(float -1.0, float -3.0)
  %d = call i32 @inside(float 0x7FF8000000000000, float 1.0)
  %e = call i32 @chosen(i32 1, i32 2)
  %f = call i32 @chosen(i32 2, i32 1)
  %x0 = icmp ne i32 %a, 10
  %x1 = icmp ne i32 %b, 20
  %x2 = icmp ne i32 %c, 20
  %x3 = icmp ne i32 %d, 10
  %x4 = icmp ne i32 %e, 9
  %x5 = icmp ne i32 %f, 10
  %y0 = or i1 %x0, %x1
  %y1 = or i1 %x2, %x3
  %y2 = or i1 %x4, %x5
  %z0 = or i1 %y0, %y1
  %z = or i1 %z0, %y2
  %r = zext i1 %z to i32
  ret i32 %r
}
