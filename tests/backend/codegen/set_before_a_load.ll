; Text that is a constant when a string has none, as Unreal's *String is: the constant's address is written before the jump, though the
; other way loads the register as the first thing it does.
; optimized bytes 1: 837908007403488b19
target triple = "x86_64-pc-windows-msvc"
@none = internal constant [2 x i16] [i16 5, i16 0]
@text = internal constant [2 x i16] [i16 9, i16 0]
@full = internal global { ptr, i32 } { ptr @text, i32 2 }
@bare = internal global { ptr, i32 } zeroinitializer
define i32 @first(ptr %p, i32 %k) noinline {
  %c = load i16, ptr %p
  %w = zext i16 %c to i32
  %r = add i32 %w, %k
  ret i32 %r
}
define i32 @twice(ptr %s, i32 %k) noinline {
entry:
  %na = getelementptr inbounds i8, ptr %s, i64 8
  %n = load i32, ptr %na
  %some = icmp ne i32 %n, 0
  br i1 %some, label %has, label %all
has:
  %p = load ptr, ptr %s
  br label %all
all:
  %q = phi ptr [ %p, %has ], [ @none, %entry ]
  %a = call i32 @first(ptr %q, i32 %k)
  %b = call i32 @first(ptr %q, i32 %a)
  ret i32 %b
}
define i32 @main() {
  %a = call i32 @twice(ptr @full, i32 1)
  %b = call i32 @twice(ptr @bare, i32 %a)
  %r = sub i32 %b, 29
  ret i32 %r
}
