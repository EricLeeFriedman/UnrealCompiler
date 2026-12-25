; expect: 0
; optimized bytes 1: ff0975
; optimized bytes 1: 482bca488bc1c3
; optimized bytes 1: 65488b042530000000
; optimized bytes 1: 48f7c1000080ff74
; What an update in memory leaves is asked by its flags: "--P->Used == 0" is a dec and a jump, also where the comparison was with one before
; the subtraction. (Not when something is stored in between, or when the jump asks something else.) An address and the number that it
; is have one register, an address less a number is one subtraction, and the thread's own block is read from its constant address.
; A question to an argument with some of its bits left out comes before the prologue. What is asked there stays a question about the
; argument, also when the number less that constant is made right before it.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@count = internal global i32 0, align 4
@word = internal global i32 0, align 4
@block = internal global [64 x i8] zeroinitializer, align 16

define void @seen(i32 %n) noinline {
  %v = load volatile i32, ptr @count, align 4
  %s = add i32 %v, %n
  store volatile i32 %s, ptr @count, align 4
  ret void
}
define i32 @release(ptr %p) noinline {
  %v = load i32, ptr %p, align 4
  %n = add i32 %v, -1
  store i32 %n, ptr %p, align 4
  %last = icmp eq i32 %v, 1
  br i1 %last, label %gone, label %kept
gone:
  call void @seen(i32 1)
  ret i32 1
kept:
  ret i32 0
}
define i32 @release_and_store(ptr %p, ptr %q) noinline {
  %v = load i32, ptr %p, align 4
  %n = add i32 %v, -1
  store i32 %n, ptr %p, align 4
  store i32 5, ptr %q, align 4
  %last = icmp eq i32 %n, 0
  br i1 %last, label %gone, label %kept
gone:
  call void @seen(i32 1)
  ret i32 1
kept:
  ret i32 0
}
define i32 @release_below(ptr %p) noinline {
  %v = load i32, ptr %p, align 4
  %n = add i32 %v, -1
  store i32 %n, ptr %p, align 4
  %less = icmp slt i32 %n, 0
  br i1 %less, label %gone, label %kept
gone:
  call void @seen(i32 1)
  ret i32 1
kept:
  ret i32 0
}
; (In a loop, with something to copy on the way around.)
define i32 @drain(ptr %p, i32 %a, i32 %b) noinline {
entry:
  br label %loop
loop:
  %x = phi i32 [ %a, %entry ], [ %y, %loop ]
  %y = phi i32 [ %b, %entry ], [ %x, %loop ]
  %s = phi i32 [ 0, %entry ], [ %s.n, %loop ]
  %d = mul i32 %s, 3
  %s.n = add i32 %d, %x
  %v = load i32, ptr %p, align 4
  %n = add i32 %v, -1
  store i32 %n, ptr %p, align 4
  %more = icmp ne i32 %n, 0
  br i1 %more, label %loop, label %end
end:
  ret i32 %s.n
}
define ptr @before(ptr %p, i64 %n) noinline {
  %back = sub i64 0, %n
  %r = getelementptr i8, ptr %p, i64 %back
  ret ptr %r
}
define i64 @behind(ptr %p) noinline {
  %a = ptrtoint ptr %p to i64
  %b = add i64 %a, 112
  %q = inttoptr i64 %b to ptr
  %r = call i64 @as_number(ptr %q)
  ret i64 %r
}
define i64 @as_number(ptr %p) noinline {
  %a = ptrtoint ptr %p to i64
  ret i64 %a
}
define ptr @own_block() noinline {
  %t = load ptr, ptr addrspace(256) inttoptr (i32 48 to ptr addrspace(256)), align 8
  ret ptr %t
}
define i64 @segment(ptr %p, i64 %k) noinline {
  %a = ptrtoint ptr %p to i64
  %s = and i64 %a, -8388608
  %none = icmp eq i64 %s, 0
  br i1 %none, label %end, label %some
some:
  call void @seen(i32 1)
  call void @seen(i32 1)
  %q = inttoptr i64 %s to ptr
  %r = getelementptr i8, ptr %q, i64 %k
  %n = ptrtoint ptr %r to i64
  ret i64 %n
end:
  ret i64 0
}
define i32 @all_but_one(i32 %n) noinline {
entry:
  %left = add i32 %n, -1
  %one = icmp eq i32 %n, 1
  br i1 %one, label %end, label %loop
loop:
  %i = phi i32 [ %left, %entry ], [ %i.n, %loop ]
  call void @seen(i32 1)
  %i.n = add i32 %i, -1
  %done = icmp eq i32 %i.n, 0
  br i1 %done, label %end, label %loop
end:
  ret i32 0
}
define i32 @main() {
  store volatile i32 2, ptr @word, align 4
  %a = call i32 @release(ptr @word)
  %b = call i32 @release(ptr @word)
  store volatile i32 1, ptr @word, align 4
  %c = call i32 @release_and_store(ptr @word, ptr @word)
  store volatile i32 1, ptr @word, align 4
  %d = call i32 @release_below(ptr @word)
  %e = call i32 @release_below(ptr @word)
  store volatile i32 4, ptr @word, align 4
  %f = call i32 @drain(ptr @word, i32 1, i32 2)
  %in = getelementptr i8, ptr @block, i64 40
  %g = call ptr @before(ptr %in, i64 40)
  %same = icmp eq ptr %g, @block
  %h = zext i1 %same to i32
  %i = call i64 @behind(ptr null)
  %i32 = trunc i64 %i to i32
  %j = call i64 @segment(ptr null, i64 1)
  %k = call i64 @segment(ptr inttoptr (i64 8388612 to ptr), i64 -8388607)
  %jk = add i64 %j, %k
  %jk32 = trunc i64 %jk to i32
  %l = call i32 @all_but_one(i32 1)
  %m = call i32 @all_but_one(i32 4)
  %n = load volatile i32, ptr @count, align 4
  %b1 = mul i32 %b, 2
  %c1 = mul i32 %c, 4
  %d1 = mul i32 %d, 8
  %e1 = mul i32 %e, 16
  %h1 = mul i32 %h, 32
  %s0 = or i32 %a, %b1
  %s1 = or i32 %s0, %c1
  %s2 = or i32 %s1, %d1
  %s3 = or i32 %s2, %e1
  %s4 = or i32 %s3, %h1
; (2, 4, 16 and 32: 54. drain: ((1*3+2)*3+1)*3+2 = 50. 112, 1, and eight times seen.)
  %t1 = add i32 %s4, %f
  %t2 = add i32 %t1, %i32
  %t3 = add i32 %t2, %jk32
  %t4 = add i32 %t3, %n
  %r = sub i32 %t4, 225
  ret i32 %r
}
