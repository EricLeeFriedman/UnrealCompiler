; A thread's own variable that is named for one load or store is found there. Its address is kept for a loop, and for
; uses one after the other, also over a branch, but not past a call.
; count 3: llvm.threadlocal.address.p0\(ptr @
; count 1: = freeze ptr @counter$
; count 1: = freeze ptr @cells$
target triple = "x86_64-pc-windows-msvc"

@counter = thread_local global i32 5
@cells = thread_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4]
@single = internal thread_local global i64 0

declare ptr @llvm.threadlocal.address.p0(ptr)

define void @called() noinline {
  %p = call ptr @llvm.threadlocal.address.p0(ptr @single)
  store volatile i64 9, ptr %p
  ret void
}
define i32 @branch(i32 %x) noinline {
entry:
  %p = call ptr @llvm.threadlocal.address.p0(ptr @counter)
  %a = load i32, ptr %p
  %c = icmp slt i32 %a, %x
  br i1 %c, label %less, label %end
less:
  %q = call ptr @llvm.threadlocal.address.p0(ptr @counter)
  store i32 %x, ptr %q
  br label %end
end:
  ret i32 %a
}
define i32 @past.call() noinline {
  %p = call ptr @llvm.threadlocal.address.p0(ptr @counter)
  %a = load i32, ptr %p
  %a1 = add i32 %a, 1
  store i32 %a1, ptr %p
  call void @called()
  %b = load volatile i32, ptr @counter
  %b2 = add i32 %b, 2
  store volatile i32 %b2, ptr @counter
  ret i32 %b2
}
define i32 @sum(i64 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i1, %loop ]
  %s = phi i32 [ 0, %entry ], [ %s1, %loop ]
  %p = getelementptr i32, ptr @cells, i64 %i
  %x = load i32, ptr %p
  %y = load volatile i32, ptr getelementptr (i8, ptr @cells, i64 4)
  call void @called()
  %z = mul i32 %x, %y
  %s1 = add i32 %s, %z
  %i1 = add i64 %i, 1
  %more = icmp ult i64 %i1, %n
  br i1 %more, label %loop, label %end
end:
  ret i32 %s1
}
define ptr @address() noinline {
  %p = call ptr @llvm.threadlocal.address.p0(ptr @cells)
  ret ptr %p
}
define i32 @main() {
  %a = call i32 @branch(i32 7)
  %b = call i32 @past.call()
  %c = call i32 @sum(i64 4)
  %p = call ptr @address()
  %q = getelementptr i32, ptr %p, i64 3
  %d = load i32, ptr %q
  %h = load i64, ptr @single
  %h1 = trunc i64 %h to i32
  %b1 = mul i32 %b, 10
  %c1 = mul i32 %c, 100
  %d1 = mul i32 %d, 10000
  %h2 = mul i32 %h1, 100000
  %s1 = add i32 %a, %b1
  %s2 = add i32 %s1, %c1
  %s3 = add i32 %s2, %d1
  %s4 = add i32 %s3, %h2
  %bad = icmp ne i32 %s4, 942105
  %r = zext i1 %bad to i32
  ret i32 %r
}
