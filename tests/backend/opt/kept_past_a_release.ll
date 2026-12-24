; not interpreted: clean-ups
; A reference that was moved from is null, whatever another reference's release does: the slot it is in is given to nobody
; but a clean-up, where an exception goes, and an atomic instruction on another object does not write it.
; count 1: atomicrmw add
; count 1: cmpxchg
; gone: = load ptr, ptr %v[0-9]+, align 8
target triple = "x86_64-pc-windows-msvc"
@count = global i32 5
@calls = global i32 0
declare i32 @__CxxFrameHandler3(...)
declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)
define internal void @drop(ptr %p) nounwind noinline {
  store volatile ptr null, ptr %p
  ret void
}
define internal void @call() noinline {
  %n = load volatile i32, ptr @calls
  %n1 = add i32 %n, 1
  store volatile i32 %n1, ptr @calls
  ret void
}
define internal i32 @release(ptr %x) noinline personality ptr @__CxxFrameHandler3 {
  %s = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %s, i8 0, i64 16, i1 false)
  %k = atomicrmw add ptr %x, i32 -1 seq_cst, align 4
  %l = icmp eq i32 %k, 5
  br i1 %l, label %b, label %d
b:
  invoke void @call() to label %d unwind label %u
u:
  %p = cleanuppad within none []
  %s8 = getelementptr i8, ptr %s, i64 8
  call void @drop(ptr %s8) [ "funclet"(token %p) ]
  cleanupret from %p unwind to caller
d:
  %s9 = getelementptr i8, ptr %s, i64 8
  %y = load ptr, ptr %s9, align 8
  %z = icmp ne ptr %y, null
  br i1 %z, label %e, label %g
e:
  call void @drop(ptr %y)
  br label %g
g:
  ret i32 %k
}
; One that is on the slot itself does.
define internal i32 @own() noinline {
  %s = alloca [2 x i32], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %s, i8 0, i64 8, i1 false)
  %t = getelementptr i32, ptr %s, i64 1
  %pair = cmpxchg ptr %t, i32 0, i32 9 seq_cst seq_cst
  %a = load i32, ptr %s
  %b = load i32, ptr %t
  %c = add i32 %a, %b
  ret i32 %c
}
define i32 @main() {
  %a = call i32 @release(ptr @count)
  %b = call i32 @own()
  %c = load volatile i32, ptr @calls
  %d = load volatile i32, ptr @count
  %e = add i32 %a, %b
  %f = add i32 %e, %c
  %g = add i32 %f, %d
  %r = sub i32 %g, 19
  ret i32 %r
}
