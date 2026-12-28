; The address of a member that is not the first is never null, and that of the first may be.
; count 1: icmp
target triple = "x86_64-pc-windows-msvc"
define i32 @member(ptr %p) noinline {
  %m = getelementptr inbounds i8, ptr %p, i64 16
  %none = icmp eq ptr %m, null
  br i1 %none, label %no, label %yes
no:
  ret i32 5
yes:
  %v = load i32, ptr %m
  ret i32 %v
}
define i32 @first(ptr %p) noinline {
  %m = getelementptr inbounds { i32, i32 }, ptr %p, i64 0, i32 0
  %none = icmp eq ptr %m, null
  %r = select i1 %none, i32 7, i32 9
  ret i32 %r
}
@object = global [5 x i32] [i32 1, i32 2, i32 3, i32 4, i32 6]
define i32 @main() {
  %a = call i32 @member(ptr @object)
  %b = call i32 @first(ptr null)
  %c = add i32 %a, %b
  %r = sub i32 %c, 13
  ret i32 %r
}
