; A value that is needed after a call gets a register that calls keep when that saves as much as saving the register costs: two
; accesses of the frame. What only the report of a failed check needs does not count.
; bytes 2: 89542420
; bytes 1: 534883ec208bda
target triple = "x86_64-pc-windows-msvc"
declare void @llvm.debugtrap()
define i32 @other(i32 %x) noinline { ret i32 %x }
define i32 @used_once(i32 %x, i32 %y) noinline {
  %a = call i32 @other(i32 %x)
  %b = xor i32 %a, %y
  ret i32 %b
}
define i32 @used_twice(i32 %x, i32 %y) noinline {
  %a = call i32 @other(i32 %x)
  %b = xor i32 %a, %y
  %c = call i32 @other(i32 %b)
  %d = sub i32 %c, %y
  ret i32 %d
}
define internal i1 @failed(i32 %x) noinline cold {
  %r = icmp eq i32 %x, 12345
  ret i1 %r
}
define i32 @for_a_failed_check(i32 %x, i32 %y) noinline {
  %a = call i32 @other(i32 %x)
  %b = xor i32 %a, %y
  %bad = icmp eq i32 %b, 77
  br i1 %bad, label %report, label %fine
report:
  %stop = call i1 @failed(i32 %y)
  br i1 %stop, label %trap, label %fine
trap:
  call void @llvm.debugtrap()
  br label %fine
fine:
  %c = call i32 @other(i32 %b)
  ret i32 %c
}
define i32 @main() {
  %a = call i32 @used_once(i32 6, i32 5)
  %b = call i32 @used_twice(i32 6, i32 5)
  %c = call i32 @for_a_failed_check(i32 72, i32 5)
  %ab = mul i32 %a, 100
  %cc = mul i32 %c, 10000
  %s = add i32 %ab, %b
  %t = add i32 %s, %cc
  %r = sub i32 %t, 770298
  ret i32 %r
}
