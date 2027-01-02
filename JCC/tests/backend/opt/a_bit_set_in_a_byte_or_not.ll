; count 0: br i1 %
; count 1: = select
; A flag of one byte is set when a bit of a number is. The side that sets it widens the byte, sets the bit and cuts the
; result off again: two instructions, as the lower part of a number is where the number is. So there is no branch.
target triple = "x86_64-pc-windows-msvc"

define internal i8 @set(i8 %byte, i32 %code, i32 %mask) {
entry:
  %some = and i32 %code, %mask
  %is = icmp ne i32 %some, 0
  br i1 %is, label %then, label %end

then:
  %wide = sext i8 %byte to i32
  %with = or i32 %wide, 1
  %cut = trunc i32 %with to i8
  br label %end

end:
  %result = phi i8 [ %byte, %entry ], [ %cut, %then ]
  ret i8 %result
}

define i32 @main() {
  %v = load volatile i32, ptr @code
  %byte = trunc i32 %v to i8
  %a = call i8 @set(i8 %byte, i32 %v, i32 2)
  %wrong = icmp ne i8 %a, 7
  %r = zext i1 %wrong to i32
  ret i32 %r
}

@code = global i32 6
