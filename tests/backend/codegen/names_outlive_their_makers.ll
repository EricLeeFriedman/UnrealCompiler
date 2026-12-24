; A value that is another name for its wider maker's register is needed after its maker is: what a phi is given on the
; same way must not go to that register first.
target triple = "x86_64-pc-windows-msvc"

@g = global i16 7
@sum = global i64 0

define void @add(i64 %x) noinline optnone {
  %s = load i64, ptr @sum
  %t = mul i64 %s, 5
  %u = add i64 %t, %x
  store i64 %u, ptr @sum
  ret void
}

define i32 @main() {
b0:
  br label %b27
b26:
  br label %b28
b27:
  br label %b28
b28:
  %v582 = phi i64 [ 0, %b26 ], [ 4, %b27 ]
  %v583 = and i64 %v582, 3
  %v584 = trunc i64 %v583 to i16
  %v587 = trunc i64 0 to i16
  store i16 %v587, ptr @g
  br label %b30
b29:
  br label %b30
b30:
  %v614 = phi i16 [ 1, %b28 ], [ 0, %b29 ]
  %v615 = phi i16 [ %v584, %b28 ], [ 0, %b29 ]
  %v627 = zext i16 %v614 to i32
  %v628 = icmp ule i32 %v627, 0
  br i1 %v628, label %b31, label %b32
b31:
  br label %b33
b32:
  br label %b33
b33:
  call void @add(i64 3)
  %v695 = sext i16 %v615 to i64
  call void @add(i64 %v695)
  %v715 = load i64, ptr @sum
  %bad = icmp ne i64 %v715, 15
  %code = zext i1 %bad to i32
  ret i32 %code
}
