; How the place of a member is asked for where the compiler has no word for it: the address it has in an object at null.
; gone: getelementptr
; gone: ptrtoint
; want: ret i32 0
target triple = "x86_64-pc-windows-msvc"
%Thing = type { i64, [22 x i64], i16, i16 }
@out = global i64 0
define i32 @main() {
  %a = getelementptr inbounds %Thing, ptr null, i32 0, i32 3
  %b = ptrtoint ptr %a to i64
  store volatile i64 %b, ptr @out
  %c = getelementptr i8, ptr %a, i64 -187
  %d = ptrtoint ptr %c to i64
  %e = add i64 %d, 1
  %f = icmp ne i64 %b, 186
  %f1 = zext i1 %f to i32
  %g = trunc i64 %e to i32
  %h = or i32 %f1, %g
  %x = load volatile i64, ptr @out
  %y = sub i64 %x, 186
  %z = trunc i64 %y to i32
  %w = or i32 %h, 0
  %r = icmp eq i32 %w, 0
  br i1 %r, label %good, label %bad
good:
  ret i32 0
bad:
  ret i32 1
}
