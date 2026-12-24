; An index that is one of a few small numbers needs no check: where it was chosen, and as the counter of a loop that ends by
; one. (`check(Index >= 0 && Index < 3)` in the operator of a vector of three.)
; gone: call void @stop
; gone: icmp uge
; gone: icmp ult
; And a number whose lowest bit is set is not zero.
; gone: @odd.*\n.*add
target triple = "x86_64-pc-windows-msvc"
define void @stop() noinline noreturn {
  unreachable
}
define internal double @at(ptr %v, i32 %i) alwaysinline {
  %a = icmp sge i32 %i, 0
  br i1 %a, label %more, label %bad
more:
  %b = icmp slt i32 %i, 3
  br i1 %b, label %good, label %bad
bad:
  call void @stop()
  unreachable
good:
  %x = sext i32 %i to i64
  %p = getelementptr double, ptr %v, i64 %x
  %d = load double, ptr %p
  ret double %d
}
define double @largest(ptr %v) noinline {
  %y1 = getelementptr double, ptr %v, i64 1
  %z1 = getelementptr double, ptr %v, i64 2
  %x = load double, ptr %v
  %y = load double, ptr %y1
  %z = load double, ptr %z1
  %c = fcmp ogt double %x, %y
  br i1 %c, label %first, label %second
first:
  %c1 = fcmp ogt double %x, %z
  %i1 = select i1 %c1, i32 0, i32 2
  br label %join
second:
  %c2 = fcmp ogt double %y, %z
  %i2 = select i1 %c2, i32 1, i32 2
  br label %join
join:
  %i = phi i32 [ %i1, %first ], [ %i2, %second ]
  %r = call double @at(ptr %v, i32 %i)
  ret double %r
}
define double @sum(ptr %v, ptr %times) noinline {
entry:
  %i.at = alloca i32
  %s.at = alloca double
  store i32 0, ptr %i.at
  store double 0.0, ptr %s.at
  br label %head
head:
  %i = load i32, ptr %i.at
  %c = icmp slt i32 %i, 3
  br i1 %c, label %body, label %done
body:
  %d = call double @at(ptr %v, i32 %i)
  %n = load volatile i32, ptr %times
  %nd = sitofp i32 %n to double
  %m = fmul double %d, %nd
  %s = load double, ptr %s.at
  %s2 = fadd double %s, %m
  store double %s2, ptr %s.at
  %i2 = add nsw i32 %i, 1
  store i32 %i2, ptr %i.at
  br label %head
done:
  %r = load double, ptr %s.at
  ret double %r
}
define i32 @odd(i32 %x) noinline {
  %twice = shl i32 %x, 1
  %one = add i32 %twice, 1
  %c = icmp eq i32 %one, 0
  %r = select i1 %c, i32 5, i32 7
  ret i32 %r
}
define i32 @main() {
  %v = alloca [3 x double]
  %n = alloca i32
  store i32 2, ptr %n
  %y = getelementptr double, ptr %v, i64 1
  %z = getelementptr double, ptr %v, i64 2
  store double 1.0, ptr %v
  store double 4.0, ptr %y
  store double 3.0, ptr %z
  %a = call double @largest(ptr %v)
  %b = call double @sum(ptr %v, ptr %n)
  %o = call i32 @odd(i32 -1)
  %c1 = fcmp une double %a, 4.0
  %c2 = fcmp une double %b, 16.0
  %c3 = icmp ne i32 %o, 7
  %e1 = or i1 %c1, %c2
  %e = or i1 %e1, %c3
  %r = zext i1 %e to i32
  ret i32 %r
}
