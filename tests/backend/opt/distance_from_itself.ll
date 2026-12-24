; `Num - (Num - 1)`, as the end of an array is worked out when its last element goes, is known. So is that nothing has to be moved.
; gone: @last.*sub
; gone: call void @move
; count 2: sext
target triple = "x86_64-pc-windows-msvc"

declare void @llvm.trap()
define void @move(i32 %n) noinline {
  call void @llvm.trap()
  unreachable
}

define i32 @last(i32 %n) noinline {
  %index = sub nsw i32 %n, 1
  %after = sub nsw i32 %n, %index
  %some = icmp ne i32 %after, 1
  br i1 %some, label %more, label %done
more:
  call void @move(i32 %after)
  br label %done
done:
  ret i32 %index
}

; Widened, when nothing may go over the end.
define i64 @wide(i32 %n) noinline {
  %a = add nsw i32 %n, 5
  %b = add nsw i32 %n, -2
  %x = sext i32 %a to i64
  %y = sext i32 %b to i64
  %d = sub i64 %x, %y
  ret i64 %d
}

; It may here.
define i64 @over(i32 %n) noinline {
  %a = add i32 %n, 1
  %x = sext i32 %a to i64
  %y = sext i32 %n to i64
  %d = sub i64 %x, %y
  ret i64 %d
}

define i32 @main() {
  %a = call i32 @last(i32 -2147483647)
  %b = call i64 @wide(i32 100)
  %c = call i64 @over(i32 2147483647)
  %x = icmp ne i32 %a, -2147483648
  %y = icmp ne i64 %b, 7
  %z = icmp ne i64 %c, -4294967295
  %xy = or i1 %x, %y
  %bad = or i1 %xy, %z
  %r = zext i1 %bad to i32
  ret i32 %r
}
