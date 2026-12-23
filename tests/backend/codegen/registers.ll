; Values that share a register, because one ends where the other begins, and what stops them from it.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@sink = global i64 0

define internal i64 @opaque(i64 %x) noinline {
  store volatile i64 %x, ptr @sink
  %y = load volatile i64, ptr @sink
  ret i64 %y
}

; Two phis that change places every round.
define internal i64 @swap(i64 %a, i64 %b, i64 %n) noinline {
entry:
  br label %loop
loop:
  %x = phi i64 [ %a, %entry ], [ %y, %loop ]
  %y = phi i64 [ %b, %entry ], [ %x, %loop ]
  %i = phi i64 [ 0, %entry ], [ %next, %loop ]
  %next = add i64 %i, 1
  %more = icmp ult i64 %next, %n
  br i1 %more, label %loop, label %done
done:
  %high = shl i64 %x, 8
  %all = or i64 %high, %y
  ret i64 %all
}

; The counter is still wanted after its next value is made, in the loop and after it.
define internal i64 @both(i64 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 1, %entry ], [ %next, %loop ]
  %sum = phi i64 [ 0, %entry ], [ %sum2, %loop ]
  %next = add i64 %i, 2
  %square = mul i64 %i, %next
  %sum2 = add i64 %sum, %square
  %more = icmp slt i64 %i, %n
  br i1 %more, label %loop, label %done
done:
  %s1 = mul i64 %next, 1000
  %s2 = add i64 %s1, %i
  %s3 = mul i64 %s2, 100000
  %s4 = add i64 %s3, %sum2
  ret i64 %s4
}

; Arguments in registers and on the stack, whole and floating, that live through a loop and a call.
define internal i64 @arguments(i32 %a, double %b, i64 %c, i16 %d, i64 %e, double %f, i32 %g) noinline {
entry:
  %start = sext i16 %d to i64
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %join ]
  %t = phi i64 [ %start, %entry ], [ %t2, %join ]
  %fi = sitofp i32 %i to double
  %p = fmul double %fi, %b
  %q = fadd double %p, %f
  %qi = fptosi double %q to i64
  %odd = and i32 %i, 1
  %is = icmp eq i32 %odd, 0
  br i1 %is, label %calls, label %join
calls:
  %r = call i64 @opaque(i64 %e)
  br label %join
join:
  %m = phi i64 [ %r, %calls ], [ %c, %loop ]
  %u = add i64 %t, %qi
  %t2 = add i64 %u, %m
  %next = add i32 %i, 1
  %more = icmp ne i32 %next, %a
  br i1 %more, label %loop, label %done
done:
  %gw = zext i32 %g to i64
  %w = xor i64 %t2, %gw
  ret i64 %w
}

; The low half of a value is read after the last use of the value itself, which another then follows.
define internal i64 @half(i64 %a, i64 %b) noinline {
entry:
  %v = mul i64 %a, 4294967311
  %c = icmp ugt i64 %b, 5
  br i1 %c, label %more, label %out
more:
  %low = trunc i64 %v to i32
  %h = lshr i64 %v, 32
  %w = mul i64 %h, %b
  %low2 = mul i32 %low, 3
  %lw = zext i32 %low2 to i64
  %s = add i64 %w, %lw
  br label %out
out:
  %z = phi i64 [ %v, %entry ], [ %s, %more ]
  ret i64 %z
}

; More values than registers, in a loop without calls (which has two more to give) and around one with a call.
define internal i64 @crowd(i64 %n, i64 %k) noinline {
entry:
  %a0 = mul i64 %k, 3
  %b0 = mul i64 %k, 5
  %c0 = mul i64 %k, 7
  %d0 = mul i64 %k, 11
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i1, %loop ]
  %a = phi i64 [ %a0, %entry ], [ %a1, %loop ]
  %b = phi i64 [ %b0, %entry ], [ %b1, %loop ]
  %c = phi i64 [ %c0, %entry ], [ %c1, %loop ]
  %d = phi i64 [ %d0, %entry ], [ %d1, %loop ]
  %e = phi i64 [ 1, %entry ], [ %e1, %loop ]
  %f = phi i64 [ 2, %entry ], [ %f1, %loop ]
  %g = phi i64 [ 3, %entry ], [ %g1, %loop ]
  %h = phi i64 [ 4, %entry ], [ %a, %loop ]
  %a1 = add i64 %a, %b
  %b1 = xor i64 %b, %c
  %c1 = add i64 %d, %c
  %sh = and i64 %i, 7
  %d2 = shl i64 %e, %sh
  %d1 = add i64 %d2, %d
  %e1 = sub i64 %f, %e
  %f1 = add i64 %g, %h
  %g1 = xor i64 %g, %a1
  %i1 = add i64 %i, 1
  %more = icmp ne i64 %i1, %n
  br i1 %more, label %loop, label %after
after:
  %r = call i64 @opaque(i64 %a1)
  %s0 = add i64 %r, %b1
  %s1 = xor i64 %s0, %c1
  %s2 = add i64 %s1, %d1
  %s3 = xor i64 %s2, %e1
  %s4 = add i64 %s3, %f1
  %s5 = xor i64 %s4, %g1
  %s6 = add i64 %s5, %h
  %s7 = add i64 %s6, %a0
  ret i64 %s7
}

define i32 @main() {
  %r1 = call i64 @swap(i64 5, i64 9, i64 4)
  %c1 = icmp ne i64 %r1, 2309
  %r2 = call i64 @both(i64 9)
  %c2 = icmp ne i64 %r2, 1100900215
  %r3 = call i64 @arguments(i32 7, double 1.5, i64 100, i16 -3, i64 1000, double 0.25, i32 77)
  %c3 = icmp ne i64 %r3, 4266
  %r4 = call i64 @half(i64 1234567, i64 9)
  %c4 = icmp ne i64 %r4, 66666618
  %r5 = call i64 @crowd(i64 13, i64 17)
  %c5 = icmp ne i64 %r5, 7536346
  %o1 = or i1 %c1, %c2
  %o2 = or i1 %o1, %c3
  %o3 = or i1 %o2, %c4
  %o4 = or i1 %o3, %c5
  %code = zext i1 %o4 to i32
  ret i32 %code
}
