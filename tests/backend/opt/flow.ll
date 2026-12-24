; A loop that tests at its start tests at its end instead; "a && b" is two branches and no value; and one number
; in every element of a vector is one shuffle.
; gone: phi i1
; gone: insertelement .* i32 3
; count 1: shufflevector
target triple = "x86_64-pc-windows-msvc"

@cells = global [8 x i32] [i32 5, i32 9, i32 2, i32 0, i32 7, i32 1, i32 1, i32 1]

; for (i = 0; i < n && cells[i] != stop; i++) sum += cells[i]
define i32 @until(i32 %n, i32 %stop) noinline {
entry:
  %i = alloca i32
  %sum = alloca i32
  store i32 0, ptr %i
  store i32 0, ptr %sum
  br label %cond
cond:
  %i1 = load i32, ptr %i
  %small = icmp slt i32 %i1, %n
  br i1 %small, label %rhs, label %decide
rhs:
  %i2 = load i32, ptr %i
  %w = sext i32 %i2 to i64
  %p = getelementptr inbounds [8 x i32], ptr @cells, i64 0, i64 %w
  %v = load i32, ptr %p
  %other = icmp ne i32 %v, %stop
  br label %decide
decide:
  %go = phi i1 [ false, %cond ], [ %other, %rhs ]
  br i1 %go, label %body, label %end
body:
  %i3 = load i32, ptr %i
  %w3 = sext i32 %i3 to i64
  %p3 = getelementptr inbounds [8 x i32], ptr @cells, i64 0, i64 %w3
  %v3 = load i32, ptr %p3
  %s = load i32, ptr %sum
  %s2 = add i32 %s, %v3
  store i32 %s2, ptr %sum
  %next = add i32 %i3, 1
  store i32 %next, ptr %i
  br label %cond
end:
  %r = load i32, ptr %sum
  ret i32 %r
}

; Loops in a loop, one that never runs, and a block nothing reaches among them.
define i32 @nested(i32 %n) noinline {
entry:
  %i = alloca i32
  %j = alloca i32
  %t = alloca i32
  store i32 0, ptr %i
  store i32 0, ptr %t
  br label %outer
lost:
  br label %outer
outer:
  %i1 = load i32, ptr %i
  %c1 = icmp slt i32 %i1, %n
  br i1 %c1, label %start, label %end
start:
  store i32 0, ptr %j
  br label %inner
inner:
  %j1 = load i32, ptr %j
  %i2 = load i32, ptr %i
  %c2 = icmp slt i32 %j1, %i2
  br i1 %c2, label %body, label %after
body:
  %t1 = load i32, ptr %t
  %m = mul i32 %j1, 3
  %t2 = add i32 %t1, %m
  store i32 %t2, ptr %t
  %j2 = add i32 %j1, 1
  store i32 %j2, ptr %j
  br label %inner
after:
  %i3 = load i32, ptr %i
  %i4 = add i32 %i3, 1
  store i32 %i4, ptr %i
  br label %outer
end:
  %r = load i32, ptr %t
  ret i32 %r
}

define float @spread(float %x) noinline {
  %a = insertelement <4 x float> undef, float %x, i32 0
  %b = insertelement <4 x float> %a, float %x, i32 1
  %c = insertelement <4 x float> %b, float %x, i32 2
  %d = insertelement <4 x float> %c, float %x, i32 3
  %e = fmul <4 x float> %d, <float 1.0, float 2.0, float 3.0, float 4.0>
  %f = extractelement <4 x float> %e, i32 3
  ret float %f
}

define i32 @main() {
  %a = call i32 @until(i32 8, i32 0)
  %b = call i32 @until(i32 2, i32 0)
  %c = call i32 @until(i32 0, i32 0)
  %d = call i32 @nested(i32 5)
  %e = call i32 @nested(i32 0)
  %f = call float @spread(float 2.5)
  %a1 = icmp eq i32 %a, 16
  %b1 = icmp eq i32 %b, 14
  %c1 = icmp eq i32 %c, 0
  %d1 = icmp eq i32 %d, 30
  %e1 = icmp eq i32 %e, 0
  %f1 = fcmp oeq float %f, 10.0
  %x1 = and i1 %a1, %b1
  %x2 = and i1 %x1, %c1
  %x3 = and i1 %x2, %d1
  %x4 = and i1 %x3, %e1
  %x5 = and i1 %x4, %f1
  %r = select i1 %x5, i32 0, i32 1
  ret i32 %r
}
