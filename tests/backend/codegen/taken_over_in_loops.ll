; expect: 0
; optimized bytes 1: 483334df4869f643420f00488bc648c1e8204833f0
; A loop with a call in it, whose number is in a register that calls keep: what each round makes of the number is made in that register
; as soon as the number is not needed any more, not in one of its own and then copied. And one where the number is needed again.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@words = global [4 x i64] [i64 3, i64 5, i64 7, i64 11], align 16
@seen = internal global i64 0, align 8

define internal void @note(i64 %a) noinline {
  %s = load volatile i64, ptr @seen, align 8
  %t = add i64 %s, %a
  store volatile i64 %t, ptr @seen, align 8
  ret void
}

define i64 @folded(ptr %p, i64 %salt) noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i.n, %loop ]
  %h = phi i64 [ %salt, %entry ], [ %h.n, %loop ]
  %q = getelementptr i64, ptr %p, i64 %i
  %w = load i64, ptr %q, align 8
  %x = xor i64 %h, %w
  %m = mul i64 %x, 1000003
  %s = lshr i64 %m, 32
  %h.n = xor i64 %s, %m
  call void @note(i64 %i)
  %i.n = add i64 %i, 1
  %done = icmp eq i64 %i.n, 4
  br i1 %done, label %out, label %loop
out:
  ret i64 %h.n
}

define i64 @needed_again(ptr %p, i64 %salt) noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i.n, %loop ]
  %h = phi i64 [ %salt, %entry ], [ %h.n, %loop ]
  %q = getelementptr i64, ptr %p, i64 %i
  %w = load i64, ptr %q, align 8
  %x = xor i64 %h, %w
  %m = mul i64 %x, 1000003
  %s = lshr i64 %m, 32
  %y = sub i64 %s, %m
  %h.n = xor i64 %y, %h
  call void @note(i64 %h)
  %i.n = add i64 %i, 1
  %done = icmp eq i64 %i.n, 4
  br i1 %done, label %out, label %loop
out:
  ret i64 %h.n
}

define i32 @main() {
  %a = call i64 @folded(ptr @words, i64 1)
  %b = call i64 @needed_again(ptr @words, i64 1)
  %seen = load volatile i64, ptr @seen, align 8
  %a.is = icmp eq i64 %a, 6560775255185003586
  %b.is = icmp eq i64 %b, -4127352320421236132
  %s.is = icmp eq i64 %seen, -2004311014690685962
  %ab = and i1 %a.is, %b.is
  %abs = and i1 %ab, %s.is
  %r = select i1 %abs, i32 0, i32 1
  ret i32 %r
}
