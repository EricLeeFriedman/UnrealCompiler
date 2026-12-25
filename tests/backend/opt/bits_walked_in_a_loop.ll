; The set bits of a word, one after another: how many bits are below the lowest one is how far it is from the end, also when a
; function counts them that becomes part of the loop. The word is not zero there, so one instruction says it, and the highest too.
; count 0: llvm.ctpop.i64\(i64 %v
; count 2: call i64 @llvm.cttz.i64\(i64 %v[0-9]+, i1 true\)
; count 1: call i64 @llvm.cttz.i64\(i64 %v[0-9]+, i1 false\)
; count 1: call i32 @llvm.ctlz.i32\(i32 %v[0-9]+, i1 true\)
; count 1: call i32 @llvm.ctlz.i32\(i32 %v[0-9]+, i1 false\)
target triple = "x86_64-pc-windows-msvc"
declare i64 @llvm.ctpop.i64(i64)
declare i64 @llvm.cttz.i64(i64, i1)
declare i32 @llvm.ctlz.i32(i32, i1)

define internal i64 @count(i64 %v) {
  %r = call i64 @llvm.ctpop.i64(i64 %v)
  ret i64 %r
}

define i64 @walk(i64 %word) noinline {
  %some = icmp ne i64 %word, 0
  br i1 %some, label %loop, label %done
loop:
  %w = phi i64 [ %word, %0 ], [ %rest, %loop ]
  %sum = phi i64 [ 0, %0 ], [ %next, %loop ]
  %minus = sub i64 0, %w
  %bit = and i64 %w, %minus
  %below = sub i64 %bit, 1
  %at = call i64 @count(i64 %below)
  %three = mul i64 %sum, 3
  %next = add i64 %three, %at
  %less = sub i64 %w, 1
  %rest = and i64 %w, %less
  %more = icmp ne i64 %rest, 0
  br i1 %more, label %loop, label %done
done:
  %r = phi i64 [ 7, %0 ], [ %next, %loop ]
  ret i64 %r
}

define i64 @lowest(i64 %w) noinline {
  %some = icmp eq i64 %w, 0
  br i1 %some, label %none, label %one
one:
  %at = call i64 @llvm.cttz.i64(i64 %w, i1 false)
  ret i64 %at
none:
  ret i64 100
}

; Nothing says that this one is not zero.
define i64 @any(i64 %w) noinline {
  %minus = sub i64 0, %w
  %bit = and i64 %minus, %w
  %below = add i64 %bit, -1
  %at = call i64 @count(i64 %below)
  ret i64 %at
}

define i32 @highest(i32 %w) noinline {
  %large = icmp ugt i32 %w, 9
  br i1 %large, label %one, label %two
one:
  %at = call i32 @llvm.ctlz.i32(i32 %w, i1 false)
  ret i32 %at
two:
  %all = call i32 @llvm.ctlz.i32(i32 %w, i1 false)
  %r = add i32 %all, 1000
  ret i32 %r
}

define i32 @main() {
  %a = call i64 @walk(i64 -9223372036854775790)
  %b = call i64 @walk(i64 0)
  %c = call i64 @lowest(i64 4096)
  %d = call i64 @lowest(i64 0)
  %e = call i64 @any(i64 0)
  %f = call i64 @any(i64 48)
  %g = call i32 @highest(i32 1000)
  %h = call i32 @highest(i32 0)
  %x0 = icmp ne i64 %a, 84
  %x1 = icmp ne i64 %b, 7
  %x2 = icmp ne i64 %c, 12
  %x3 = icmp ne i64 %d, 100
  %x4 = icmp ne i64 %e, 64
  %x5 = icmp ne i64 %f, 4
  %x6 = icmp ne i32 %g, 22
  %x7 = icmp ne i32 %h, 1032
  %y0 = or i1 %x0, %x1
  %y1 = or i1 %x2, %x3
  %y2 = or i1 %x4, %x5
  %y3 = or i1 %x6, %x7
  %z0 = or i1 %y0, %y1
  %z1 = or i1 %y2, %y3
  %z = or i1 %z0, %z1
  %r = zext i1 %z to i32
  ret i32 %r
}
