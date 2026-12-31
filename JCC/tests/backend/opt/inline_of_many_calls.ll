; What a function that mostly calls others would save by being copied is little, and its calls would be there twice: it stays.
; One whose other calls are only seldom made is copied.
; count 2: call void @mostly_calls
; gone: call void @seldom_calls
target triple = "x86_64-pc-windows-msvc"
@sum = global i32 0
define void @step(i32 %n) noinline {
  %s = load volatile i32, ptr @sum
  %t = add i32 %s, %n
  store volatile i32 %t, ptr @sum
  ret void
}
define void @mostly_calls(i32 %n) {
  call void @step(i32 %n)
  %a = add i32 %n, 1
  call void @step(i32 %a)
  %b = mul i32 %n, 3
  call void @step(i32 %b)
  %c = xor i32 %n, 5
  call void @step(i32 %c)
  %d = shl i32 %n, 2
  call void @step(i32 %d)
  %e = sub i32 1, %n
  call void @step(i32 %e)
  %f = and i32 %n, 6
  call void @step(i32 %f)
  ret void
}
define void @seldom_calls(i32 %n) {
  %s = load volatile i32, ptr @sum
  %t = add i32 %s, %n
  store volatile i32 %t, ptr @sum
  %is = icmp sgt i32 %t, 1000
  br i1 %is, label %far, label %done, !prof !{!"branch_weights", i32 1, i32 2000}
far:
  call void @step(i32 -1)
  call void @step(i32 -2)
  call void @step(i32 -3)
  call void @step(i32 -4)
  call void @step(i32 -5)
  br label %done
done:
  ret void
}
define i32 @main() {
  %n = load volatile i32, ptr @sum
  call void @mostly_calls(i32 %n)
  %m = load volatile i32, ptr @sum
  call void @mostly_calls(i32 %m)
  call void @seldom_calls(i32 %m)
  call void @seldom_calls(i32 %n)
  %s = load volatile i32, ptr @sum
  %e = sub i32 %s, 80
  ret i32 %e
}
