; A function that makes its result where its caller says returns that address, from the register it is in when it still is.
; bytes 1: 48891148c7410807000000488bc1c3
target triple = "x86_64-pc-windows-msvc"
%P = type { i64, i64, i64 }
@n = global i64 4
define i64 @next(i64 %x) noinline {
  %a = load i64, ptr @n
  %b = add i64 %a, %x
  store i64 %b, ptr @n
  ret i64 %b
}
define void @simple(ptr sret(%P) %r, i64 %x) noinline {
  store i64 %x, ptr %r
  %q = getelementptr i8, ptr %r, i64 8
  store i64 7, ptr %q
  ret void
}
define void @after_calls(ptr sret(%P) %r, i64 %x) noinline {
  %a = call i64 @next(i64 %x)
  store i64 %a, ptr %r
  %c = icmp sgt i64 %a, 5
  br i1 %c, label %more, label %done
more:
  %b = call i64 @next(i64 1)
  %q = getelementptr i8, ptr %r, i64 8
  store i64 %b, ptr %q
  ret void
done:
  ret void
}
define void @passed_on(ptr sret(%P) %r, i64 %x) noinline {
  %y = add i64 %x, 1
  call void @after_calls(ptr sret(%P) %r, i64 %y)
  ret void
}
define i32 @main() {
  %s = alloca %P
  %t = alloca %P
  call void @simple(ptr sret(%P) %s, i64 5)
  %a = load i64, ptr %s
  call void @passed_on(ptr sret(%P) %t, i64 2)
  %b = load i64, ptr %t
  %q = getelementptr i8, ptr %t, i64 8
  %c = load i64, ptr %q
  %same = call i64 @address(ptr @after_calls, ptr %s)
  %ps = ptrtoint ptr %s to i64
  %ok = icmp eq i64 %same, %ps
  %d = add i64 %a, %b
  %e = add i64 %d, %c
  %f = icmp eq i64 %e, 20
  %g = and i1 %ok, %f
  %h = select i1 %g, i32 0, i32 1
  ret i32 %h
}
define i64 @address(ptr %f, ptr %to) noinline {
  %r = call i64 %f(ptr %to, i64 0)
  ret i64 %r
}
