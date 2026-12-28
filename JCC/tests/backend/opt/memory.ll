; What a load gives: the value stored, unless something between may have changed it.
; count 0: load i32, ptr @known
; count 2: load i32, ptr @other
; count 1: load volatile
; want: ret i32 %
target triple = "x86_64-pc-windows-msvc"
@known = constant [2 x i32] [i32 7, i32 9]
@other = global i32 1
@seen = global i32 5

define void @change() noinline {
  store i32 3, ptr @other
  ret void
}
define i32 @main() {
  %k = load i32, ptr @known
  store i32 1, ptr @seen
  %a = load i32, ptr @other
  store i32 2, ptr @seen
  %b = load i32, ptr @other
  call void @change()
  %c = load i32, ptr @other
  %v = load volatile i32, ptr @seen
  %s1 = add i32 %a, %b
  %s2 = add i32 %s1, %c
  %s3 = add i32 %s2, %v
  %s4 = add i32 %s3, %k
  %r = sub i32 %s4, 14
  ret i32 %r
}
