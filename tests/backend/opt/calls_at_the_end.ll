; A call that is the last thing a function does is a jump, when what it is given fits where the function's own arguments
; were and it is not given the address of something in the function's frame.
; count 1: = tail call i32 @six\(i32 %v2, i32 %v1, i32 %v3, i32 %v4, i32 %v5, i32 %v6\)
; count 1: tail call i32 %
; count 2: tail call i32 @one\(
; count 1: tail call void @fill
; count 1: ^  %v[0-9]+ = call i32 @reads
; gone: tail call i32 @(reads|narrow|seven)
; gone: tail call i32 @six\(.*i32 %v6, i32 %v5\)
target triple = "x86_64-pc-windows-msvc"

@seen = global i32 0
@table = global [2 x ptr] [ptr @one, ptr @two]

define i32 @one(i32 %x) noinline {
  %s = load volatile i32, ptr @seen
  %t = add i32 %s, %x
  store volatile i32 %t, ptr @seen
  ret i32 %t
}
define i32 @two(i32 %x) noinline {
  %y = mul i32 %x, 2
  %r = call i32 @one(i32 %y)
  ret i32 %r
}
define i32 @six(i32 %a, i32 %b, i32 %c, i32 %d, i32 %e, i32 %f) noinline {
  %s = load volatile i32, ptr @seen
  %b1 = mul i32 %b, 10
  %c1 = mul i32 %c, 100
  %d1 = mul i32 %d, 1000
  %e1 = mul i32 %e, 10000
  %f1 = mul i32 %f, 100000
  %1 = add i32 %a, %b1
  %2 = add i32 %1, %c1
  %3 = add i32 %2, %d1
  %4 = add i32 %3, %e1
  %5 = add i32 %4, %f1
  ret i32 %5
}
; The two on the stack stay where they are.
define i32 @passes_on(i32 %a, i32 %b, i32 %c, i32 %d, i32 %e, i32 %f) noinline {
  %r = call i32 @six(i32 %b, i32 %a, i32 %c, i32 %d, i32 %e, i32 %f)
  ret i32 %r
}
; Each of the two would be written over before it is read.
define i32 @swaps(i32 %a, i32 %b, i32 %c, i32 %d, i32 %e, i32 %f) noinline {
  %r = call i32 @six(i32 %a, i32 %b, i32 %c, i32 %d, i32 %f, i32 %e)
  ret i32 %r
}
; There is no room for so many.
define i32 @seven(i32 %a) noinline {
  %r = call i32 @six(i32 %a, i32 %a, i32 %a, i32 %a, i32 %a, i32 7)
  ret i32 %r
}
define i32 @through(i64 %which, i32 %x) noinline {
  %p = getelementptr inbounds ptr, ptr @table, i64 %which
  %f = load ptr, ptr %p
  %y = add i32 %x, 1
  %r = call i32 %f(i32 %y)
  ret i32 %r
}
; The callee reads what is in this one's frame.
define i32 @reads(ptr %p) noinline {
  %a = load volatile i32, ptr %p
  %q = getelementptr i8, ptr %p, i64 4
  %b = load volatile i32, ptr %q
  %r = sub i32 %a, %b
  ret i32 %r
}
define i32 @shows(i32 %x) noinline {
  %slot = alloca [2 x i32], align 8
  store volatile i32 %x, ptr %slot
  %q = getelementptr i8, ptr %slot, i64 4
  store volatile i32 3, ptr %q
  %r = call i32 @reads(ptr %slot)
  ret i32 %r
}
; Several ways to one return, one of which has a call before it; registers of the caller are saved meanwhile.
define i32 @chooses(i32 %x) noinline {
entry:
  %a = call i32 @one(i32 1)
  %b = call i32 @one(i32 1)
  %c = icmp sgt i32 %x, 5
  br i1 %c, label %yes, label %no
yes:
  %s = add i32 %x, %a
  %r = call i32 @one(i32 %s)
  br label %end
no:
  %d = mul i32 %a, %b
  br label %end
end:
  %v = phi i32 [ %r, %yes ], [ %d, %no ]
  ret i32 %v
}
; The callee says nothing of the bits above, which this one's caller may count on.
define signext i8 @narrow(i32 %x) noinline {
  %y = load volatile i32, ptr @seen
  %z = sub i32 %x, 1
  %t = trunc i32 %z to i8
  ret i8 %t
}
define zeroext i8 @widens(i32 %x) noinline {
  %r = call i8 @narrow(i32 %x)
  ret i8 %r
}
; What is returned in memory: the address is the function's own, or another, which its caller would not expect.
define void @fill(ptr sret([4 x i32]) %to, i32 %x) noinline {
  store volatile i32 %x, ptr %to
  ret void
}
define void @fills(ptr sret([4 x i32]) %to, i32 %x) noinline {
  %y = add i32 %x, 1
  call void @fill(ptr sret([4 x i32]) %to, i32 %y)
  ret void
}
define void @fills_another(ptr sret([4 x i32]) %to, ptr %other, i32 %x) noinline {
  store volatile i32 %x, ptr %to
  call void @fill(ptr sret([4 x i32]) %other, i32 %x)
  ret void
}

define i32 @expect(i32 %got, i32 %want, i32 %at) noinline {
  %same = icmp eq i32 %got, %want
  %r = select i1 %same, i32 0, i32 %at
  ret i32 %r
}
define i32 @main() {
  %a = alloca [4 x i32], align 16
  %b = alloca [4 x i32], align 16
  %1 = call i32 @passes_on(i32 1, i32 2, i32 3, i32 4, i32 5, i32 6)
  %e1 = call i32 @expect(i32 %1, i32 654312, i32 1)
  %2 = call i32 @swaps(i32 1, i32 2, i32 3, i32 4, i32 5, i32 6)
  %e2 = call i32 @expect(i32 %2, i32 564321, i32 2)
  %3 = call i32 @seven(i32 1)
  %e3 = call i32 @expect(i32 %3, i32 711111, i32 4)
  %4 = call i32 @through(i64 1, i32 9)
  %e4 = call i32 @expect(i32 %4, i32 20, i32 8)
  %5 = call i32 @shows(i32 45)
  %e5 = call i32 @expect(i32 %5, i32 42, i32 16)
  %6 = call i32 @chooses(i32 6)
  %e6 = call i32 @expect(i32 %6, i32 49, i32 32)
  %7 = call i32 @chooses(i32 1)
  %e7 = call i32 @expect(i32 %7, i32 2550, i32 64)
  %8 = call zeroext i8 @widens(i32 0)
  %w8 = zext i8 %8 to i32
  %e8 = call i32 @expect(i32 %w8, i32 255, i32 128)
  call void @fills(ptr sret([4 x i32]) %a, i32 4)
  %9 = load volatile i32, ptr %a
  %e9 = call i32 @expect(i32 %9, i32 5, i32 256)
  call void @fills_another(ptr sret([4 x i32]) %a, ptr %b, i32 7)
  %10 = load volatile i32, ptr %b
  %e10 = call i32 @expect(i32 %10, i32 7, i32 512)
  %o1 = or i32 %e1, %e2
  %o2 = or i32 %o1, %e3
  %o3 = or i32 %o2, %e4
  %o4 = or i32 %o3, %e5
  %o5 = or i32 %o4, %e6
  %o6 = or i32 %o5, %e7
  %o7 = or i32 %o6, %e8
  %o8 = or i32 %o7, %e9
  %o9 = or i32 %o8, %e10
  ret i32 %o9
}
