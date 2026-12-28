; A function that must be copied into its callers is, also where the two call each other in a circle: an allocator that reports to
; something that allocates. The one that is optimized first keeps its call.
; gone: call i32 @take_inline
target triple = "x86_64-pc-windows-msvc"

@left = global i32 3, align 4
@sum = global i32 0, align 4

define linkonce_odr i32 @take_inline(i32 %n) alwaysinline {
  %l = load i32, ptr @left, align 4
  %go = icmp sgt i32 %l, 0
  br i1 %go, label %report, label %end
report:
  %m = sub i32 %l, 1
  store i32 %m, ptr @left, align 4
  %x = call i32 @report(i32 %n)
  br label %end
end:
  %s = load i32, ptr @sum, align 4
  %t = add i32 %s, %n
  store i32 %t, ptr @sum, align 4
  ret i32 %t
}

define i32 @report(i32 %n) noinline {
  %k = add i32 %n, 1
  %r = call i32 @take(i32 %k)
  ret i32 %r
}

define i32 @take(i32 %n) noinline {
  %r = call i32 @take_inline(i32 %n)
  ret i32 %r
}

define i32 @main() {
  %r = call i32 @take(i32 10)  ; 13 + 12 + 11 + 10
  %ok = icmp ne i32 %r, 46
  %e = zext i1 %ok to i32
  ret i32 %e
}
