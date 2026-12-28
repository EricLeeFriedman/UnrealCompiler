; expect: 0
; A value that a later block passes to a call is made in the register the call wants, also in one that an argument of the
; function has just left; not in one that something is still in.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@total = internal global i64 0, align 8
@pair = internal global [2 x i64] [i64 7, i64 0], align 16

define internal i64 @take(i64 %a, i64 %b) noinline {
  %t = load volatile i64, ptr @total, align 8
  %x = mul i64 %t, 10
  %y = mul i64 %b, 3
  %z = add i64 %x, %a
  %w = add i64 %z, %y
  store volatile i64 %w, ptr @total, align 8
  ret i64 %w
}

; The argument ends at the load.
define internal void @one(ptr %p) noinline {
  %v = load i64, ptr %p, align 8
  %c = icmp eq i64 %v, 0
  br i1 %c, label %end, label %call
call:
  %r = call i64 @take(i64 %v, i64 1)
  br label %end
end:
  ret void
}

; It is needed after the call as well, and there is another argument.
define internal i64 @both(ptr %p, i64 %n) noinline {
  %v = load i64, ptr %p, align 8
  %c = icmp eq i64 %v, 0
  br i1 %c, label %second, label %first
first:
  %r = call i64 @take(i64 %v, i64 %n)
  br label %second
second:
  %q = getelementptr i8, ptr %p, i64 8
  %w = load i64, ptr %q, align 8
  %d = icmp eq i64 %w, 0
  br i1 %d, label %third, label %end
third:
  %s = call i64 @take(i64 %w, i64 %n)
  ret i64 %s
end:
  ret i64 %n
}

; The argument is used after what is made, in the same block; and two change places.
define internal i64 @still(i64 %a, i64 %b, i64 %n) noinline {
  %x = add i64 %b, 1
  %y = mul i64 %a, 5
  %z = add i64 %y, %b
  %c = icmp ugt i64 %z, %n
  br i1 %c, label %call, label %end
call:
  %r = call i64 @take(i64 %x, i64 %y)
  %s = add i64 %r, %a
  ret i64 %s
end:
  %t = call i64 @take(i64 %b, i64 %a)
  ret i64 %t
}

define i32 @main() {
  call void @one(ptr @pair)                                                   ; 7 + 3 = 10
  %a = call i64 @both(ptr @pair, i64 2)                                       ; 100 + 7 + 6 = 113; 1130 + 0 + 6 = 1136
  %b = call i64 @still(i64 2, i64 3, i64 1)                                   ; 11360 + 4 + 30 = 11394, + 2
  %c = call i64 @still(i64 2, i64 3, i64 100)                                 ; 113940 + 3 + 6 = 113949
  %f1 = icmp ne i64 %a, 1136
  %f2 = icmp ne i64 %b, 11396
  %f3 = icmp ne i64 %c, 113949
  %g1 = select i1 %f1, i32 1, i32 0
  %g2 = select i1 %f2, i32 2, i32 %g1
  %g3 = select i1 %f3, i32 3, i32 %g2
  ret i32 %g3
}
